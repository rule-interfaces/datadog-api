import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricIngestedIndexedVolume: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.MetricIngestedIndexedVolume.TypeValue.metricVolumes)
        public let type: Datadog.MetricIngestedIndexedVolume.TypeValue
        public var attributes: Datadog.MetricIngestedIndexedVolumeAttributes?
        public var id: String?

        public init(attributes: Datadog.MetricIngestedIndexedVolumeAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .metricVolumes
        }

        private init(type: Datadog.MetricIngestedIndexedVolume.TypeValue, attributes: Datadog.MetricIngestedIndexedVolumeAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.MetricIngestedIndexedVolume.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MetricIngestedIndexedVolume {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metricVolumes = "metric_volumes"
    }
}
