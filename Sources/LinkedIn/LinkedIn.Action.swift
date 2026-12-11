import Coder_Macros
public import JSON
public import JSON_Macros

extension LinkedIn {
    @Coded
    @frozen public struct Action<Value: JSON.Coded & Hashable & Sendable>: JSON.Coded, Hashable, Sendable {
        public var value: Value

        public init(value: Value) {
            self.value = value
        }
    }
}
