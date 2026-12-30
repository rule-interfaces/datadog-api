public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BudgetWithEntriesDataAttributesEntriesItemsTagFiltersItems: Hashable, Sendable, JSON.Coded {
        public var tagKey: String?
        public var tagValue: String?

        public init(tagKey: String? = nil, tagValue: String? = nil) {
            self.tagKey = tagKey
            self.tagValue = tagValue
        }
    }
}
