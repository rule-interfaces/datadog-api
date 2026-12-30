public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArbitraryRuleResponseDataAttributesStrategyAllocatedByItemsAllocatedTagsItems: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var value: String

        public init(key: String, value: String) {
            self.key = key
            self.value = value
        }
    }
}
