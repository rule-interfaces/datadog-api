import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_12
public import Datadog_Types_13
public import Datadog_Types_16
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Spec: Hashable, Sendable, JSON.Coded {
        public var annotations: [Datadog.Annotation]?
        @Named("connectionEnvs")
        public var connectionEnvs: [Datadog.ConnectionEnv]?
        public var handle: String?
        @Named("inputSchema")
        public var inputSchema: Datadog.InputSchema?
        @Named("outputSchema")
        public var outputSchema: Datadog.OutputSchema?
        public var steps: [Datadog.Step]?
        public var triggers: [Datadog.Trigger]?

        public init(
            annotations: [Datadog.Annotation]? = nil,
            connectionEnvs: [Datadog.ConnectionEnv]? = nil,
            handle: String? = nil,
            inputSchema: Datadog.InputSchema? = nil,
            outputSchema: Datadog.OutputSchema? = nil,
            steps: [Datadog.Step]? = nil,
            triggers: [Datadog.Trigger]? = nil
        ) {
            self.annotations = annotations
            self.connectionEnvs = connectionEnvs
            self.handle = handle
            self.inputSchema = inputSchema
            self.outputSchema = outputSchema
            self.steps = steps
            self.triggers = triggers
        }
    }
}
