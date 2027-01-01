public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageQuotaResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var enforced: Bool
        public var orgPublicId: String
        public var usageLimit: Double
        public var pendingEffectiveFrom: String?
        public var pendingUsageLimit: Double?
        public var scope: [String: String]?

        public init(enforced: Bool, orgPublicId: String, usageLimit: Double, pendingEffectiveFrom: String? = nil, pendingUsageLimit: Double? = nil, scope: [String: String]? = nil) {
            self.enforced = enforced
            self.orgPublicId = orgPublicId
            self.usageLimit = usageLimit
            self.pendingEffectiveFrom = pendingEffectiveFrom
            self.pendingUsageLimit = pendingUsageLimit
            self.scope = scope
        }
    }
}
