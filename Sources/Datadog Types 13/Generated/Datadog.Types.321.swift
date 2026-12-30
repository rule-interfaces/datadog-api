public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineParseGrokProcessorRule: Hashable, Sendable, JSON.Coded {
        public var matchRules: [Datadog.ObservabilityPipelineParseGrokProcessorRuleMatchRule]
        public var source: String
        public var supportRules: [Datadog.ObservabilityPipelineParseGrokProcessorRuleSupportRule]?

        public init(matchRules: [Datadog.ObservabilityPipelineParseGrokProcessorRuleMatchRule], source: String, supportRules: [Datadog.ObservabilityPipelineParseGrokProcessorRuleSupportRule]? = nil) {
            self.matchRules = matchRules
            self.source = source
            self.supportRules = supportRules
        }
    }
}
