public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostAnomalyDismissal: Hashable, Sendable, JSON.Coded {
        public var cause: String
        public var dismissalId: String
        public var message: String
        public var updatedAt: Int64
        public var updatedBy: String

        public init(cause: String, dismissalId: String, message: String, updatedAt: Int64, updatedBy: String) {
            self.cause = cause
            self.dismissalId = dismissalId
            self.message = message
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
        }
    }
}
