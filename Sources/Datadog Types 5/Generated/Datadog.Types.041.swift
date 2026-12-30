public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OCIConfigAttributes: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var createdAt: String
        public var status: String
        public var statusUpdatedAt: String
        public var updatedAt: String
        public var errorMessages: [String]?

        public init(accountId: String, createdAt: String, status: String, statusUpdatedAt: String, updatedAt: String, errorMessages: [String]? = nil) {
            self.accountId = accountId
            self.createdAt = createdAt
            self.status = status
            self.statusUpdatedAt = statusUpdatedAt
            self.updatedAt = updatedAt
            self.errorMessages = errorMessages
        }
    }
}
