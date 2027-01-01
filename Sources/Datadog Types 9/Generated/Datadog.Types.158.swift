public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BudgetWithEntriesDataAttributesEntriesItems: Hashable, Sendable, JSON.Coded {
        public var amount: Double?
        public var costs: Datadog.BudgetWithEntriesDataAttributesEntriesItemsCosts?
        public var month: Int64?
        public var tagFilters: [Datadog.BudgetWithEntriesDataAttributesEntriesItemsTagFiltersItems]?

        public init(
            amount: Double? = nil,
            costs: Datadog.BudgetWithEntriesDataAttributesEntriesItemsCosts? = nil,
            month: Int64? = nil,
            tagFilters: [Datadog.BudgetWithEntriesDataAttributesEntriesItemsTagFiltersItems]? = nil
        ) {
            self.amount = amount
            self.costs = costs
            self.month = month
            self.tagFilters = tagFilters
        }
    }
}
