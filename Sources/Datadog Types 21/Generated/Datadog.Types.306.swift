public import Datadog_Types_1
public import Datadog_Types_18
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineOcsfMappingCustom: Hashable, Sendable, JSON.Coded {
        public var mapping: [Datadog.ObservabilityPipelineOcsfMappingCustomFieldMapping]
        public var metadata: Datadog.ObservabilityPipelineOcsfMappingCustomMetadata
        public var version: Int64

        public init(mapping: [Datadog.ObservabilityPipelineOcsfMappingCustomFieldMapping], metadata: Datadog.ObservabilityPipelineOcsfMappingCustomMetadata, version: Int64) {
            self.mapping = mapping
            self.metadata = metadata
            self.version = version
        }
    }
}
