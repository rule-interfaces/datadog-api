import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricDistinctVolume: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.MetricDistinctVolume.TypeValue.distinctMetricVolumes)
        public let type: Datadog.MetricDistinctVolume.TypeValue
        public var attributes: Datadog.MetricDistinctVolumeAttributes?
        public var id: String?

        public init(attributes: Datadog.MetricDistinctVolumeAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .distinctMetricVolumes
        }

        private init(type: Datadog.MetricDistinctVolume.TypeValue, attributes: Datadog.MetricDistinctVolumeAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.MetricDistinctVolume.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MetricDistinctVolume {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case distinctMetricVolumes = "distinct_metric_volumes"
    }
}
