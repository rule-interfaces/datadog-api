public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAstRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var fileEncoding: String
        public var language: String

        public init(code: String, fileEncoding: String, language: String) {
            self.code = code
            self.fileEncoding = fileEncoding
            self.language = language
        }
    }
}
