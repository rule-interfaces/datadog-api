public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArbitraryCostUpsertRequestDataAttributesStrategy: Hashable, Sendable, JSON.Coded {
        public var method: String
        public var allocatedBy: [Datadog.ArbitraryCostUpsertRequestDataAttributesStrategyAllocatedByItems]?
        public var allocatedByFilters: [Datadog.ArbitraryCostUpsertRequestDataAttributesStrategyAllocatedByFiltersItems]?
        public var allocatedByTagKeys: [String]?
        public var basedOnCosts: [Datadog.ArbitraryCostUpsertRequestDataAttributesStrategyBasedOnCostsItems]?
        public var basedOnTimeseries: JSON?
        public var evaluateGroupedByFilters: [Datadog.ArbitraryCostUpsertRequestDataAttributesStrategyEvaluateGroupedByFiltersItems]?
        public var evaluateGroupedByTagKeys: [String]?
        public var granularity: String?

        public init(
            method: String,
            allocatedBy: [Datadog.ArbitraryCostUpsertRequestDataAttributesStrategyAllocatedByItems]? = nil,
            allocatedByFilters: [Datadog.ArbitraryCostUpsertRequestDataAttributesStrategyAllocatedByFiltersItems]? = nil,
            allocatedByTagKeys: [String]? = nil,
            basedOnCosts: [Datadog.ArbitraryCostUpsertRequestDataAttributesStrategyBasedOnCostsItems]? = nil,
            basedOnTimeseries: JSON? = nil,
            evaluateGroupedByFilters: [Datadog.ArbitraryCostUpsertRequestDataAttributesStrategyEvaluateGroupedByFiltersItems]? = nil,
            evaluateGroupedByTagKeys: [String]? = nil,
            granularity: String? = nil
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
        }
    }
}
