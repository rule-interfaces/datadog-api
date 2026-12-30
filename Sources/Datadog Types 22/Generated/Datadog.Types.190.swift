public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringSignalsBulkTriageUpdateResult: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var events: [Datadog.SecurityMonitoringSignalsBulkTriageEvent]

        public init(count: Int64, events: [Datadog.SecurityMonitoringSignalsBulkTriageEvent]) {
            self.count = count
            self.events = events
        }
    }
}
