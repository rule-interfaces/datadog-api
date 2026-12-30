public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArbitraryCostUpsertRequestDataAttributesStrategyAllocatedByItems: Hashable, Sendable, JSON.Coded {
        public var allocatedTags: [Datadog.ArbitraryCostUpsertRequestDataAttributesStrategyAllocatedByItemsAllocatedTagsItems]
        public var percentage: Double

        public init(allocatedTags: [Datadog.ArbitraryCostUpsertRequestDataAttributesStrategyAllocatedByItemsAllocatedTagsItems], percentage: Double) {
            self.allocatedTags = allocatedTags
            self.percentage = percentage
        }
    }
}
