public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeploymentRuleOptionsMonitorId: Hashable, Sendable, JSON.Coded {
        public var groups: [String]
        public var id: String

        public init(groups: [String], id: String) {
            self.groups = groups
            self.id = id
        }
    }
}
