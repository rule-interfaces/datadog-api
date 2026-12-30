public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedMonitor: Hashable, Sendable, JSON.Coded {
        public var deletedMonitorId: Int64?

        public init(deletedMonitorId: Int64? = nil) {
            self.deletedMonitorId = deletedMonitorId
        }
    }
}
