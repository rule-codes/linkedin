import IETF_RFC_3986
import IETF_RFC_9110
public import LinkedIn

extension LinkedIn.Videos {
    public static var holding: Self {
        Self(
            initialize: { input throws(LinkedIn.Failure) in
                let size = Int(clamping: input.request.request.size)
                guard size > 0 else {
                    throw .refused(LinkedIn.Error(code: "BAD_REQUEST", message: "fileSizeBytes"), .badRequest)
                }
                let part = 4_194_304
                let parts = stride(from: 0, to: size, by: part).enumerated().map { index, first in
                    LinkedIn.Upload.Part(
                        address: IETF.RFC.`3986`.URI(unchecked: "https://www.linkedin.com/dms-uploads/V/\(index)"),
                        first: Cardinal(UInt(first)),
                        last: Cardinal(UInt(min(first + part, size) - 1))
                    )
                }
                return LinkedIn.Action(value: LinkedIn.Upload(video: "urn:li:video:V", token: "upload-1", parts: parts))
            },
            finalize: { input throws(LinkedIn.Failure) in
                guard !input.request.request.parts.isEmpty else {
                    throw .refused(LinkedIn.Error(code: "BAD_REQUEST", message: "uploadedPartIds"), .badRequest)
                }
            },
            retrieve: { input throws(LinkedIn.Failure) in
                switch input.id {
                case "urn:li:video:V": return LinkedIn.Video(status: .available, reason: nil)
                case "urn:li:video:F": return LinkedIn.Video(status: .failed, reason: "codec")
                default: throw .refused(LinkedIn.Error(code: "NOT_FOUND", message: "Video \(input.id) not found"), .notFound)
                }
            }
        )
    }
}
