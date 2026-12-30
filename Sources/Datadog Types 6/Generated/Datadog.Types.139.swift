public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMExclusionFilterMeta: Hashable, Sendable, JSON.Coded {
        public var enabledAt: Int64?
        public var updatedAt: Int64?
        public var updatedByHandle: String?

        public init(enabledAt: Int64? = nil, updatedAt: Int64? = nil, updatedByHandle: String? = nil) {
            self.enabledAt = enabledAt
            self.updatedAt = updatedAt
            self.updatedByHandle = updatedByHandle
        }
    }
}
