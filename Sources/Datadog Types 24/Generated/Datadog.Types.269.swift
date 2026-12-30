public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineOcsfMapperProcessorMapping: Hashable, Sendable, JSON.Coded {
        public var include: String
        public var mapping: Datadog.ObservabilityPipelineOcsfMapperProcessorMappingMapping

        public init(include: String, mapping: Datadog.ObservabilityPipelineOcsfMapperProcessorMappingMapping) {
            self.include = include
            self.mapping = mapping
        }
    }
}
