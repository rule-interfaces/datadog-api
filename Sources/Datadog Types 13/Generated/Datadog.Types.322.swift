public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineParseGrokProcessorIncludeRule: Hashable, Sendable, JSON.Coded {
        public var include: String
        public var matchRules: [Datadog.ObservabilityPipelineParseGrokProcessorRuleMatchRule]
        public var name: String?
        public var supportRules: [Datadog.ObservabilityPipelineParseGrokProcessorRuleSupportRule]?

        public init(
            include: String,
            matchRules: [Datadog.ObservabilityPipelineParseGrokProcessorRuleMatchRule],
            name: String? = nil,
            supportRules: [Datadog.ObservabilityPipelineParseGrokProcessorRuleSupportRule]? = nil
        ) {
            self.include = include
            self.matchRules = matchRules
            self.name = name
            self.supportRules = supportRules
        }
    }
}
