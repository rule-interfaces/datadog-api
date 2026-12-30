public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TagIndexingRuleOptionsData: Hashable, Sendable, JSON.Coded {
        public var dynamicTags: Datadog.TagIndexingRuleDynamicTags?
        public var managePreexistingMetrics: Bool?
        public var metricMatch: Datadog.TagIndexingRuleMetricMatch?
        public var overridePreviousRules: Bool?

        public init(
            dynamicTags: Datadog.TagIndexingRuleDynamicTags? = nil,
            managePreexistingMetrics: Bool? = nil,
            metricMatch: Datadog.TagIndexingRuleMetricMatch? = nil,
            overridePreviousRules: Bool? = nil
        ) {
            self.dynamicTags = dynamicTags
            self.managePreexistingMetrics = managePreexistingMetrics
            self.metricMatch = metricMatch
            self.overridePreviousRules = overridePreviousRules
        }
    }
}
