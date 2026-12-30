public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentInvestigationResponseSuggestions: Hashable, Sendable, JSON.Coded {
        public var mitigationSuggestions: [Datadog.SecurityAgentInvestigationMitigationSuggestion]?
        public var ruleTuningSuggestions: Datadog.SecurityAgentInvestigationRuleTuningSuggestions?

        public init(mitigationSuggestions: [Datadog.SecurityAgentInvestigationMitigationSuggestion]? = nil, ruleTuningSuggestions: Datadog.SecurityAgentInvestigationRuleTuningSuggestions? = nil) {
            self.mitigationSuggestions = mitigationSuggestions
            self.ruleTuningSuggestions = ruleTuningSuggestions
        }
    }
}
