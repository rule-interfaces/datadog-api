public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineConfigProcessorGroup: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var id: String
        public var include: String
        public var inputs: [String]
        public var displayName: String?
        public var processors: [Datadog.ObservabilityPipelineConfigProcessorItem]?

        public init(enabled: Bool, id: String, include: String, inputs: [String], displayName: String? = nil, processors: [Datadog.ObservabilityPipelineConfigProcessorItem]? = nil) {
            self.enabled = enabled
            self.id = id
            self.include = include
            self.inputs = inputs
            self.displayName = displayName
            self.processors = processors
        }
    }
}
