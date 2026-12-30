public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArbitraryRuleResponseDataAttributesStrategyAllocatedByItems: Hashable, Sendable, JSON.Coded {
        public var allocatedTags: [Datadog.ArbitraryRuleResponseDataAttributesStrategyAllocatedByItemsAllocatedTagsItems]
        public var percentage: Double

        public init(allocatedTags: [Datadog.ArbitraryRuleResponseDataAttributesStrategyAllocatedByItemsAllocatedTagsItems], percentage: Double) {
            self.allocatedTags = allocatedTags
            self.percentage = percentage
        }
    }
}
