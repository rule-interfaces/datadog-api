public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomForecastUpsertRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var budgetUid: String
        public var entries: [Datadog.CustomForecastEntry]

        public init(budgetUid: String, entries: [Datadog.CustomForecastEntry]) {
            self.budgetUid = budgetUid
            self.entries = entries
        }
    }
}
