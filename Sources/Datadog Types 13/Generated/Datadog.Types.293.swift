public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineAddEnvVarsProcessor: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var id: String
        public var include: String
        public let type: Datadog.ObservabilityPipelineAddEnvVarsProcessor.TypeValue
        public var variables: [Datadog.ObservabilityPipelineAddEnvVarsProcessorVariable]
        public var displayName: String?

        public init(enabled: Bool, id: String, include: String, variables: [Datadog.ObservabilityPipelineAddEnvVarsProcessorVariable], displayName: String? = nil) {
            self.enabled = enabled
            self.id = id
            self.include = include
            self.variables = variables
            self.displayName = displayName
            self.type = .addEnvVars
        }

        private init(
            enabled: Bool,
            id: String,
            include: String,
            type: Datadog.ObservabilityPipelineAddEnvVarsProcessor.TypeValue,
            variables: [Datadog.ObservabilityPipelineAddEnvVarsProcessorVariable],
            displayName: String?
        ) {
            self.enabled = enabled
            self.id = id
            self.include = include
            self.type = type
            self.variables = variables
            self.displayName = displayName
        }
    }
}

extension Datadog.ObservabilityPipelineAddEnvVarsProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineAddEnvVarsProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case addEnvVars = "add_env_vars"
    }
}
