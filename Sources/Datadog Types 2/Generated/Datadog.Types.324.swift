public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentGateRuleFailureMonitor: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var state: String
        public var url: String

        public init(id: String, state: String, url: String) {
            self.id = id
            self.state = state
            self.url = url
        }
    }
}
