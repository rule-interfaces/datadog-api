public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudCostAccountAttributes: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var cloud: String
        public var createdAt: String
        public var errorMessages: [String]
        public var status: String
        public var statusUpdatedAt: String
        public var updatedAt: String

        public init(accountId: String, cloud: String, createdAt: String, errorMessages: [String], status: String, statusUpdatedAt: String, updatedAt: String) {
            self.accountId = accountId
            self.cloud = cloud
            self.createdAt = createdAt
            self.errorMessages = errorMessages
            self.status = status
            self.statusUpdatedAt = statusUpdatedAt
            self.updatedAt = updatedAt
        }
    }
}
