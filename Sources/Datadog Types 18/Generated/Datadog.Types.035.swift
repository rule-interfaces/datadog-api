public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricTagCardinalitiesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.MetricTagCardinality]?
        public var meta: Datadog.MetricTagCardinalitiesMeta?

        public init(data: [Datadog.MetricTagCardinality]? = nil, meta: Datadog.MetricTagCardinalitiesMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
