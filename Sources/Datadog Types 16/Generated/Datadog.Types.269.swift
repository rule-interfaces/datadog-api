public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArbitraryRuleResponseDataAttributesStrategy: Hashable, Sendable, JSON.Coded {
        public var method: String
        public var allocatedBy: [Datadog.ArbitraryRuleResponseDataAttributesStrategyAllocatedByItems]?
        public var allocatedByFilters: [Datadog.ArbitraryRuleResponseDataAttributesStrategyAllocatedByFiltersItems]?
        public var allocatedByTagKeys: [String]?
        public var basedOnCosts: [Datadog.ArbitraryRuleResponseDataAttributesStrategyBasedOnCostsItems]?
        public var basedOnTimeseries: JSON?
        public var evaluateGroupedByFilters: [Datadog.ArbitraryRuleResponseDataAttributesStrategyEvaluateGroupedByFiltersItems]?
        public var evaluateGroupedByTagKeys: [String]?
        public var granularity: String?
        public var mappingTransform: Datadog.ArbitraryRuleMappingTransform?
        public var staticTags: [Datadog.ArbitraryRuleResponseDataAttributesStrategyAllocatedByItemsAllocatedTagsItems]?
        public var supportingTimeseries: JSON?
        public var tagTransforms: Datadog.ArbitraryRuleTagTransforms?

        public init(
            method: String,
            allocatedBy: [Datadog.ArbitraryRuleResponseDataAttributesStrategyAllocatedByItems]? = nil,
            allocatedByFilters: [Datadog.ArbitraryRuleResponseDataAttributesStrategyAllocatedByFiltersItems]? = nil,
            allocatedByTagKeys: [String]? = nil,
            basedOnCosts: [Datadog.ArbitraryRuleResponseDataAttributesStrategyBasedOnCostsItems]? = nil,
            basedOnTimeseries: JSON? = nil,
            evaluateGroupedByFilters: [Datadog.ArbitraryRuleResponseDataAttributesStrategyEvaluateGroupedByFiltersItems]? = nil,
            evaluateGroupedByTagKeys: [String]? = nil,
            granularity: String? = nil,
            mappingTransform: Datadog.ArbitraryRuleMappingTransform? = nil,
            staticTags: [Datadog.ArbitraryRuleResponseDataAttributesStrategyAllocatedByItemsAllocatedTagsItems]? = nil,
            supportingTimeseries: JSON? = nil,
            tagTransforms: Datadog.ArbitraryRuleTagTransforms? = nil
        ) {
            self.method = method
            self.allocatedBy = allocatedBy
            self.allocatedByFilters = allocatedByFilters
            self.allocatedByTagKeys = allocatedByTagKeys
            self.basedOnCosts = basedOnCosts
            self.basedOnTimeseries = basedOnTimeseries
            self.evaluateGroupedByFilters = evaluateGroupedByFilters
            self.evaluateGroupedByTagKeys = evaluateGroupedByTagKeys
            self.granularity = granularity
            self.mappingTransform = mappingTransform
            self.staticTags = staticTags
            self.supportingTimeseries = supportingTimeseries
            self.tagTransforms = tagTransforms
        }
    }
}
