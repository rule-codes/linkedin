import Coder_Macros
public import JSON
public import JSON_Macros

extension LinkedIn.Video.Initialize {
    @Coded
    @frozen public struct Request: JSON.Coded, Hashable, Sendable {
        public var owner: LinkedIn.URN
        @Named("fileSizeBytes")
        public var size: Cardinal
        @Named("uploadCaptions")
        public var captions: Bool
        @Named("uploadThumbnail")
        public var thumbnail: Bool

        public init(owner: LinkedIn.URN, size: Cardinal, captions: Bool, thumbnail: Bool) {
            self.owner = owner
            self.size = size
            self.captions = captions
            self.thumbnail = thumbnail
        }
    }
}
