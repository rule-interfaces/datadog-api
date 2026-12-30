public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomForecastEntry: Hashable, Sendable, JSON.Coded {
        public var amount: Double
        public var month: Int64
        public var tagFilters: [Datadog.CustomForecastEntryTagFilter]

        public init(amount: Double, month: Int64, tagFilters: [Datadog.CustomForecastEntryTagFilter]) {
            self.amount = amount
            self.month = month
            self.tagFilters = tagFilters
        }
    }
}
