public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageQuotaUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var enforced: Bool?
        public var pendingUsageLimit: Int64?
        public var usageLimit: Int64?

        public init(enforced: Bool? = nil, pendingUsageLimit: Int64? = nil, usageLimit: Int64? = nil) {
            self.enforced = enforced
            self.pendingUsageLimit = pendingUsageLimit
            self.usageLimit = usageLimit
        }
    }
}
