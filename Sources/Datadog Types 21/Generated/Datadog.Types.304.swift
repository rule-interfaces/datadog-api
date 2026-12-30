public import Datadog_Types_1
public import Datadog_Types_18
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineMetricEnrichmentTableFile: Hashable, Sendable, JSON.Coded {
        public var encoding: Datadog.ObservabilityPipelineEnrichmentTableFileEncoding
        public var key: Datadog.ObservabilityPipelineMetricEnrichmentTableFileKey
        public var path: String

        public init(encoding: Datadog.ObservabilityPipelineEnrichmentTableFileEncoding, key: Datadog.ObservabilityPipelineMetricEnrichmentTableFileKey, path: String) {
            self.encoding = encoding
            self.key = key
            self.path = path
        }
    }
}
