public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorDowntimeMatchResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.MonitorDowntimeMatchResponseData]?
        public var meta: Datadog.DowntimeMeta?

        public init(data: [Datadog.MonitorDowntimeMatchResponseData]? = nil, meta: Datadog.DowntimeMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
