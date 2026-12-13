import Coder_Macros
public import JSON
public import JSON_Macros

extension LinkedIn.Post {
    @Coded
    @frozen public struct Distribution: JSON.Coded, Hashable, Sendable {
        @Named("feedDistribution")
        public var feed: Feed
        @Named("targetEntities")
        public var targets: [LinkedIn.URN]
        @Named("thirdPartyDistributionChannels")
        public var channels: [String]

        public init(feed: Feed, targets: [LinkedIn.URN], channels: [String]) {
            self.feed = feed
            self.targets = targets
            self.channels = channels
        }
    }
}

extension LinkedIn.Post.Distribution {
    public static var feed: Self { Self(feed: .main, targets: [], channels: []) }
}
