public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricRelationships: Hashable, Sendable, JSON.Coded {
        public var metricVolumes: Datadog.MetricVolumesRelationship?

        public init(metricVolumes: Datadog.MetricVolumesRelationship? = nil) {
            self.metricVolumes = metricVolumes
        }
    }
}
