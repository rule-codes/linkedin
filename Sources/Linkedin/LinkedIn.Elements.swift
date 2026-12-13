import Coder_Macros
public import JSON
public import JSON_Macros

extension LinkedIn {
    @Coded
    @frozen public struct Elements<Element: JSON.Coded & Hashable & Sendable>: JSON.Coded, Hashable, Sendable {
        @Absent([])
        public var elements: [Element]

        public init(elements: [Element]) {
            self.elements = elements
        }
    }
}
