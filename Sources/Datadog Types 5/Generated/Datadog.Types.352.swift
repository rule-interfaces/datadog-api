public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineMetricEnrichmentTableTagLookup: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: Datadog.ObservabilityPipelineMetricEnrichmentTableTagLookup.TypeValue

        public init(name: String) {
            self.name = name
            self.type = .tag
        }

        private init(name: String, type: Datadog.ObservabilityPipelineMetricEnrichmentTableTagLookup.TypeValue) {
            self.name = name
            self.type = type
        }
    }
}

extension Datadog.ObservabilityPipelineMetricEnrichmentTableTagLookup.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineMetricEnrichmentTableTagLookup {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tag
    }
}
