public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMArchiveConfigUpsertAttributes: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var retentionDays: Int32?

        public init(enabled: Bool, retentionDays: Int32? = nil) {
            self.enabled = enabled
            self.retentionDays = retentionDays
        }
    }
}
