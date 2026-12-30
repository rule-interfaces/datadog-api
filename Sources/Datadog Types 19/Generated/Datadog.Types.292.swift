public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentInvestigationRuleTuningSuggestions: Hashable, Sendable, JSON.Coded {
        public var occurrenceWindowDays: Int64
        public var reasoning: String
        public var ruleId: String
        public var ruleName: String
        public var ruleSignalTotal: Int64
        public var suggestions: [Datadog.SecurityAgentInvestigationRuleTuningSuggestion]
        public var summary: String

        public init(
            occurrenceWindowDays: Int64,
            reasoning: String,
            ruleId: String,
            ruleName: String,
            ruleSignalTotal: Int64,
            suggestions: [Datadog.SecurityAgentInvestigationRuleTuningSuggestion],
            summary: String
        ) {
            self.occurrenceWindowDays = occurrenceWindowDays
            self.reasoning = reasoning
            self.ruleId = ruleId
            self.ruleName = ruleName
            self.ruleSignalTotal = ruleSignalTotal
            self.suggestions = suggestions
            self.summary = summary
        }
    }
}
