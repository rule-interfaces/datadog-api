public import Datadog_Types_1
public import Datadog_Types_18
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineEnrichmentTableFile: Hashable, Sendable, JSON.Coded {
        public var encoding: Datadog.ObservabilityPipelineEnrichmentTableFileEncoding
        public var key: [Datadog.ObservabilityPipelineEnrichmentTableFileKeyItems]
        public var path: String
        public var schema: [Datadog.ObservabilityPipelineEnrichmentTableFileSchemaItems]

        public init(
            encoding: Datadog.ObservabilityPipelineEnrichmentTableFileEncoding,
            key: [Datadog.ObservabilityPipelineEnrichmentTableFileKeyItems],
            path: String,
            schema: [Datadog.ObservabilityPipelineEnrichmentTableFileSchemaItems]
        ) {
            self.encoding = encoding
            self.key = key
            self.path = path
            self.schema = schema
        }
    }
}
