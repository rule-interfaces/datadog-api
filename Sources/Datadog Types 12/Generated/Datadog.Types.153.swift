public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorSearchResponseCounts: Hashable, Sendable, JSON.Coded {
        public var muted: [Datadog.MonitorSearchCountItem]?
        public var status: [Datadog.MonitorSearchCountItem]?
        public var tag: [Datadog.MonitorSearchCountItem]?
        public var type: [Datadog.MonitorSearchCountItem]?

        public init(
            muted: [Datadog.MonitorSearchCountItem]? = nil,
            status: [Datadog.MonitorSearchCountItem]? = nil,
            tag: [Datadog.MonitorSearchCountItem]? = nil,
            type: [Datadog.MonitorSearchCountItem]? = nil
        ) {
            self.muted = muted
            self.status = status
            self.tag = tag
            self.type = type
        }
    }
}
