public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityIaCCustomRuleValidationError: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var endColumn: Int64
        public var endLine: Int64
        public var message: String
        public var startColumn: Int64
        public var startLine: Int64

        public init(code: String, endColumn: Int64, endLine: Int64, message: String, startColumn: Int64, startLine: Int64) {
            self.code = code
            self.endColumn = endColumn
            self.endLine = endLine
            self.message = message
            self.startColumn = startColumn
            self.startLine = startLine
        }
    }
}
