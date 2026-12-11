public import HTTP
public import HTTP_Router_Interface
public import Interface

extension LinkedIn {
    @Interface
    @frozen public struct API: API.Interface, Sendable {
        public protocol Interface {
            var tokens: LinkedIn.Tokens { get }
            var organizations: LinkedIn.Organizations { get }
            var videos: LinkedIn.Videos { get }
            var posts: LinkedIn.Posts { get }
        }
    }
}

extension LinkedIn.API: HTTP.Interface {}
