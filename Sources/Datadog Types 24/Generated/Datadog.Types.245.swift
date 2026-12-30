public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var errors: [String]
        public var ruleResponses: [Datadog.AnalysisRuleResponse]

        public init(errors: [String], ruleResponses: [Datadog.AnalysisRuleResponse]) {
            self.errors = errors
            self.ruleResponses = ruleResponses
        }
    }
}
