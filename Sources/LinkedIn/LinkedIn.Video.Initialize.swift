import Coder_Macros
public import JSON
public import JSON_Macros

extension LinkedIn.Video {
    @Coded
    @frozen public struct Initialize: JSON.Coded, Hashable, Sendable {
        @Named("initializeUploadRequest")
        public var request: Request

        public init(request: Request) {
            self.request = request
        }
    }
}

extension LinkedIn.Video.Initialize {
    public init(owner: LinkedIn.URN, size: Cardinal) {
        self.init(request: Request(owner: owner, size: size, captions: false, thumbnail: false))
    }
}
