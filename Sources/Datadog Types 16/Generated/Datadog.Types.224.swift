public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DowntimeRelationships: Hashable, Sendable, JSON.Coded {
        public var createdBy: Datadog.DowntimeRelationshipsCreatedBy?
        public var monitor: Datadog.DowntimeRelationshipsMonitor?

        public init(createdBy: Datadog.DowntimeRelationshipsCreatedBy? = nil, monitor: Datadog.DowntimeRelationshipsMonitor? = nil) {
            self.createdBy = createdBy
            self.monitor = monitor
        }
    }
}
