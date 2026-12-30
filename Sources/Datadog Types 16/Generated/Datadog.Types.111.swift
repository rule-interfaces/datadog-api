public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BudgetWithEntriesDataAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Int64?
        public var createdBy: String?
        public var endMonth: Int64?
        public var entries: [Datadog.BudgetWithEntriesDataAttributesEntriesItems]?
        public var metricsQuery: String?
        public var name: String?
        public var orgId: Int64?
        public var startMonth: Int64?
        public var totalAmount: Double?
        public var updatedAt: Int64?
        public var updatedBy: String?

        public init(
            createdAt: Int64? = nil,
            createdBy: String? = nil,
            endMonth: Int64? = nil,
            entries: [Datadog.BudgetWithEntriesDataAttributesEntriesItems]? = nil,
            metricsQuery: String? = nil,
            name: String? = nil,
            orgId: Int64? = nil,
            startMonth: Int64? = nil,
            totalAmount: Double? = nil,
            updatedAt: Int64? = nil,
            updatedBy: String? = nil
        ) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.endMonth = endMonth
            self.entries = entries
            self.metricsQuery = metricsQuery
            self.name = name
            self.orgId = orgId
            self.startMonth = startMonth
            self.totalAmount = totalAmount
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
        }
    }
}
