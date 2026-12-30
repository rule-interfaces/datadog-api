public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentHealthRemediation: Hashable, Sendable, JSON.Coded {
        public var aiPrompt: String?
        public var script: Datadog.AgentHealthRemediationScript?
        public var steps: [Datadog.AgentHealthRemediationStep]?
        public var summary: String?

        public init(aiPrompt: String? = nil, script: Datadog.AgentHealthRemediationScript? = nil, steps: [Datadog.AgentHealthRemediationStep]? = nil, summary: String? = nil) {
            self.aiPrompt = aiPrompt
            self.script = script
            self.steps = steps
            self.summary = summary
        }
    }
}
