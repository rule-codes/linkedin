import Coder_Macros
public import JSON
public import JSON_Macros

extension LinkedIn {
    // UNFROZEN: LinkedIn's upload answer gains fields, such as the caption and thumbnail addresses.
    @Coded
    public struct Upload: JSON.Coded, Hashable, Sendable {
        public var video: Video.ID
        @Named("uploadToken")
        @Absent("")
        public var token: String
        @Named("uploadInstructions")
        @Absent([])
        public var parts: [Part]

        public init(video: Video.ID, token: String, parts: [Part]) {
            self.video = video
            self.token = token
            self.parts = parts
        }
    }
}
