import Coder_Macros
public import JSON
public import JSON_Macros

extension LinkedIn.Error {
    @Coded(nulls: .omitted)
    @frozen public struct Fields: JSON.Coded, Hashable, Sendable {
        public var code: String?
        public var message: String?
        @Named("serviceErrorCode")
        public var service: Cardinal?
        public var error: String?
        @Named("error_description")
        public var explanation: String?

        public init(code: String?, message: String?, service: Cardinal?, error: String?, explanation: String?) {
            self.code = code
            self.message = message
            self.service = service
            self.error = error
            self.explanation = explanation
        }
    }
}

extension LinkedIn.Error.Fields {
    public init(_ error: LinkedIn.Error) {
        self.init(code: error.code, message: error.message, service: nil, error: nil, explanation: nil)
    }
}

extension LinkedIn.Error {
    public init(_ fields: Fields) {
        if let error = fields.error {
            self.init(code: error, message: fields.explanation ?? "")
        } else {
            self.init(code: fields.code ?? fields.service.map { "\($0)" } ?? "", message: fields.message ?? "")
        }
    }
}
