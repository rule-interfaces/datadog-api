public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BudgetAttributes: Hashable, Sendable, JSON.Coded {
        public var costs: Datadog.BudgetAttributesCosts?
        public var costsPeriodEnd: Int64?
        public var costsPeriodStart: Int64?
        public var costsUnit: Datadog.BudgetAttributesCostsUnit?
        public var createdAt: Int64?
        public var createdBy: String?
        public var endMonth: Int64?
        public var entries: [Datadog.BudgetWithEntriesDataAttributesEntriesItems]?
        public var id: String?
        public var metricsQuery: String?
        public var name: String?
        public var orgId: Int64?
        public var startMonth: Int64?
        public var tags: [String]?
        public var totalAmount: Double?
        public var updatedAt: Int64?
        public var updatedBy: String?

        public init(
            costs: Datadog.BudgetAttributesCosts? = nil,
            costsPeriodEnd: Int64? = nil,
            costsPeriodStart: Int64? = nil,
            costsUnit: Datadog.BudgetAttributesCostsUnit? = nil,
            createdAt: Int64? = nil,
            createdBy: String? = nil,
            endMonth: Int64? = nil,
            entries: [Datadog.BudgetWithEntriesDataAttributesEntriesItems]? = nil,
            id: String? = nil,
            metricsQuery: String? = nil,
            name: String? = nil,
            orgId: Int64? = nil,
            startMonth: Int64? = nil,
            tags: [String]? = nil,
            totalAmount: Double? = nil,
            updatedAt: Int64? = nil,
            updatedBy: String? = nil
        ) {
            self.costs = costs
            self.costsPeriodEnd = costsPeriodEnd
            self.costsPeriodStart = costsPeriodStart
            self.costsUnit = costsUnit
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.endMonth = endMonth
            self.entries = entries
            self.id = id
            self.metricsQuery = metricsQuery
            self.name = name
            self.orgId = orgId
            self.startMonth = startMonth
            self.tags = tags
            self.totalAmount = totalAmount
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
        }
    }
}
