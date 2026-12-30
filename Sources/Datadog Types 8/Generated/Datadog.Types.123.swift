public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageQuotaBulkResultAttributes: Hashable, Sendable, JSON.Coded {
        public var enforced: Bool?
        public var error: String?
        public var orgPublicId: String?
        public var pendingEffectiveFrom: String?
        public var pendingUsageLimit: Double?
        public var scope: [String: String]?
        public var usageLimit: Double?

        public init(
            enforced: Bool? = nil,
            error: String? = nil,
            orgPublicId: String? = nil,
            pendingEffectiveFrom: String? = nil,
            pendingUsageLimit: Double? = nil,
            scope: [String: String]? = nil,
            usageLimit: Double? = nil
        ) {
            self.enforced = enforced
            self.error = error
            self.orgPublicId = orgPublicId
            self.pendingEffectiveFrom = pendingEffectiveFrom
            self.pendingUsageLimit = pendingUsageLimit
            self.scope = scope
            self.usageLimit = usageLimit
        }
    }
}
