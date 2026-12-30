public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentGateRuleFailureNarrative: Hashable, Sendable, JSON.Coded {
        public var hostgroup: String
        public var id: String

        public init(hostgroup: String, id: String) {
            self.hostgroup = hostgroup
            self.id = id
        }
    }
}
