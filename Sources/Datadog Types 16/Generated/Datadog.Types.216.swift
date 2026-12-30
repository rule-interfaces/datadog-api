public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomForecastResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var budgetUid: String
        public var createdAt: Int64
        public var createdBy: String
        public var entries: [Datadog.CustomForecastEntry]
        public var updatedAt: Int64
        public var updatedBy: String

        public init(budgetUid: String, createdAt: Int64, createdBy: String, entries: [Datadog.CustomForecastEntry], updatedAt: Int64, updatedBy: String) {
            self.budgetUid = budgetUid
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.entries = entries
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
        }
    }
}
