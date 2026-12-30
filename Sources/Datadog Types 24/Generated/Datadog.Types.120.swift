public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudWorkloadSecurityAgentRulesListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.CloudWorkloadSecurityAgentRuleData]?

        public init(data: [Datadog.CloudWorkloadSecurityAgentRuleData]? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudWorkloadSecurityAgentRuleResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CloudWorkloadSecurityAgentRuleData?

        public init(data: Datadog.CloudWorkloadSecurityAgentRuleData? = nil) {
            self.data = data
        }
    }
}
