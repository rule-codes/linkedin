import Coder_Macros
public import JSON
public import JSON_Macros

extension LinkedIn.Video.Finalize {
    @Coded
    @frozen public struct Request: JSON.Coded, Hashable, Sendable {
        public var video: LinkedIn.Video.ID
        @Named("uploadToken")
        public var token: String
        @Named("uploadedPartIds")
        public var parts: [LinkedIn.Upload.Part.Tag]

        public init(video: LinkedIn.Video.ID, token: String, parts: [LinkedIn.Upload.Part.Tag]) {
            self.video = video
            self.token = token
            self.parts = parts
        }
    }
}
