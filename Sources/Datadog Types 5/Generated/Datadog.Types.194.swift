public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorAlertTriggerAttributes: Hashable, Sendable, JSON.Coded {
        public var eventId: String
        public var eventTs: Int64
        public var monitorId: Int64

        public init(eventId: String, eventTs: Int64, monitorId: Int64) {
            self.eventId = eventId
            self.eventTs = eventTs
            self.monitorId = monitorId
        }
    }
}
