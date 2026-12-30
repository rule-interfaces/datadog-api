public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct AnalysisRuleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [String]
        public var executionTimeMs: Int64
        public var identifier: String
        public var output: String
        public var violations: [Datadog.AnalysisViolation]
        public var executionError: String?

        public init(errors: [String], executionTimeMs: Int64, identifier: String, output: String, violations: [Datadog.AnalysisViolation], executionError: String? = nil) {
            self.errors = errors
            self.executionTimeMs = executionTimeMs
            self.identifier = identifier
            self.output = output
            self.violations = violations
            self.executionError = executionError
        }
    }
}
