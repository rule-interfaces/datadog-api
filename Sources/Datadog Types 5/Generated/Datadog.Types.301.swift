public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineAddEnvVarsProcessorVariable: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var name: String

        public init(field: String, name: String) {
            self.field = field
            self.name = name
        }
    }
}
