public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineMetricEnrichmentTableMetricNameLookup: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.ObservabilityPipelineMetricEnrichmentTableMetricNameLookup.TypeValue

        public init() {
            self.type = .metricName
        }

        private init(type: Datadog.ObservabilityPipelineMetricEnrichmentTableMetricNameLookup.TypeValue) {
            self.type = type
        }
    }
}

extension Datadog.ObservabilityPipelineMetricEnrichmentTableMetricNameLookup.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineMetricEnrichmentTableMetricNameLookup {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metricName = "metric_name"
    }
}
