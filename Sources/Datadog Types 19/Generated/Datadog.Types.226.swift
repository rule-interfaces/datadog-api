public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringSignalsBulkTriageEvent: Hashable, Sendable, JSON.Coded {
        public var event: Datadog.SecurityMonitoringSignalsBulkTriageEventAttributes
        public var id: String

        public init(event: Datadog.SecurityMonitoringSignalsBulkTriageEventAttributes, id: String) {
            self.event = event
            self.id = id
        }
    }
}
