public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudWorkloadSecurityAgentRuleCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CloudWorkloadSecurityAgentRuleCreateAttributes
        public let type: Datadog.CloudWorkloadSecurityAgentRuleCreateData.TypeValue

        public init(attributes: Datadog.CloudWorkloadSecurityAgentRuleCreateAttributes) {
            self.attributes = attributes
            self.type = .agentRule
        }

        private init(attributes: Datadog.CloudWorkloadSecurityAgentRuleCreateAttributes, type: Datadog.CloudWorkloadSecurityAgentRuleCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CloudWorkloadSecurityAgentRuleCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CloudWorkloadSecurityAgentRuleCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentRule = "agent_rule"
    }
}
