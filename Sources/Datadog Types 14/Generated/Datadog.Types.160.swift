public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SingleAggregatedDnsResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var groupBys: [Datadog.SingleAggregatedDnsResponseDataAttributesGroupByItems]?
        public var metrics: [Datadog.SingleAggregatedDnsResponseDataAttributesMetricsItems]?

        public init(groupBys: [Datadog.SingleAggregatedDnsResponseDataAttributesGroupByItems]? = nil, metrics: [Datadog.SingleAggregatedDnsResponseDataAttributesMetricsItems]? = nil) {
            self.groupBys = groupBys
            self.metrics = metrics
        }
    }
}
