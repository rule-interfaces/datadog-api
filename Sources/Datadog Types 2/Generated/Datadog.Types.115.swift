public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataDeletionResponseItemAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var createdBy: String
        public var displayedTotal: Int64
        public var fromTime: Int64
        public var isCreated: Bool
        public var orgId: Int64
        public var product: String
        public var query: String
        public var startingAt: String
        public var status: String
        public var toTime: Int64
        public var totalUnrestricted: Int64
        public var updatedAt: String
        public var customerMessage: String?
        public var errorCategory: String?
        public var indexes: [String]?
        public var recoverableUntil: String?
        public var source: String?

        public init(
            createdAt: String,
            createdBy: String,
            displayedTotal: Int64,
            fromTime: Int64,
            isCreated: Bool,
            orgId: Int64,
            product: String,
            query: String,
            startingAt: String,
            status: String,
            toTime: Int64,
            totalUnrestricted: Int64,
            updatedAt: String,
            customerMessage: String? = nil,
            errorCategory: String? = nil,
            indexes: [String]? = nil,
            recoverableUntil: String? = nil,
            source: String? = nil
        ) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.displayedTotal = displayedTotal
            self.fromTime = fromTime
            self.isCreated = isCreated
            self.orgId = orgId
            self.product = product
            self.query = query
            self.startingAt = startingAt
            self.status = status
            self.toTime = toTime
            self.totalUnrestricted = totalUnrestricted
            self.updatedAt = updatedAt
            self.customerMessage = customerMessage
            self.errorCategory = errorCategory
            self.indexes = indexes
            self.recoverableUntil = recoverableUntil
            self.source = source
        }
    }
}
