public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var fileEncoding: String
        public var filename: String
        public var language: String
        public var rules: [Datadog.AnalysisRequestRule]
        public var options: Datadog.AnalysisRequestOptions?

        public init(code: String, fileEncoding: String, filename: String, language: String, rules: [Datadog.AnalysisRequestRule], options: Datadog.AnalysisRequestOptions? = nil) {
            self.code = code
            self.fileEncoding = fileEncoding
            self.filename = filename
            self.language = language
            self.rules = rules
            self.options = options
        }
    }
}
