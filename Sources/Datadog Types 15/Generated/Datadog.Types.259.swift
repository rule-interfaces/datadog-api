import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentTriggerWrapper: Hashable, Sendable, JSON.Coded {
        @Named("agentTrigger")
        public var agentTrigger: Datadog.AgentTrigger
        @Named("startStepNames")
        public var startStepNames: [String]?

        public init(agentTrigger: Datadog.AgentTrigger, startStepNames: [String]? = nil) {
            self.agentTrigger = agentTrigger
            self.startStepNames = startStepNames
        }
    }
}
