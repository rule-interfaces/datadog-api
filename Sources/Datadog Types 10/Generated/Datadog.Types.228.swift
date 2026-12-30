import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntityV3DatastoreDatadog: Hashable, Sendable, JSON.Coded {
        public var events: [Datadog.EntityV3DatadogEventItem]?
        public var logs: [Datadog.EntityV3DatadogLogItem]?
        @Named("performanceData")
        public var performanceData: Datadog.EntityV3DatadogPerformance?

        public init(events: [Datadog.EntityV3DatadogEventItem]? = nil, logs: [Datadog.EntityV3DatadogLogItem]? = nil, performanceData: Datadog.EntityV3DatadogPerformance? = nil) {
            self.events = events
            self.logs = logs
            self.performanceData = performanceData
        }
    }
}
