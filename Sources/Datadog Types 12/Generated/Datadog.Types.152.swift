public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorGroupSearchResponseCounts: Hashable, Sendable, JSON.Coded {
        public var status: [Datadog.MonitorSearchCountItem]?
        public var type: [Datadog.MonitorSearchCountItem]?

        public init(status: [Datadog.MonitorSearchCountItem]? = nil, type: [Datadog.MonitorSearchCountItem]? = nil) {
            self.status = status
            self.type = type
        }
    }
}
