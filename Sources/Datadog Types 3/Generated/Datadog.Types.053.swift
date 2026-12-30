public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExecutionPolicyTarget: Hashable, Sendable, JSON.Coded {
        public var agentTags: [String]
        public var name: String?

        public init(agentTags: [String], name: String? = nil) {
            self.agentTags = agentTags
            self.name = name
        }
    }
}
