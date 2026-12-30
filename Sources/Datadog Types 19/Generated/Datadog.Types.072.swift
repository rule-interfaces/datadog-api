public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringSignalsListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SecurityMonitoringSignal]?
        public var links: Datadog.SecurityMonitoringSignalsListResponseLinks?
        public var meta: Datadog.SecurityMonitoringSignalsListResponseMeta?

        public init(data: [Datadog.SecurityMonitoringSignal]? = nil, links: Datadog.SecurityMonitoringSignalsListResponseLinks? = nil, meta: Datadog.SecurityMonitoringSignalsListResponseMeta? = nil) {
            self.data = data
            self.links = links
            self.meta = meta
        }
    }
}
