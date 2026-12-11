import Coder_Macros
public import JSON
public import JSON_Macros

extension LinkedIn.Video {
    @Coded
    @frozen public struct Finalize: JSON.Coded, Hashable, Sendable {
        @Named("finalizeUploadRequest")
        public var request: Request

        public init(request: Request) {
            self.request = request
        }
    }
}

extension LinkedIn.Video.Finalize {
    public init(_ upload: LinkedIn.Upload, tags: [LinkedIn.Upload.Part.Tag]) {
        self.init(request: Request(video: upload.video, token: upload.token, parts: tags))
    }
}
