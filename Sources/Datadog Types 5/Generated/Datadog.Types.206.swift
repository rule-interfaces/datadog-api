import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricVolumesRelationshipData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.MetricVolumesRelationshipData.TypeValue.metricVolumes)
        public let type: Datadog.MetricVolumesRelationshipData.TypeValue
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
            self.type = .metricVolumes
        }

        private init(type: Datadog.MetricVolumesRelationshipData.TypeValue, id: String?) {
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.MetricVolumesRelationshipData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MetricVolumesRelationshipData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metricVolumes = "metric_volumes"
    }
}
