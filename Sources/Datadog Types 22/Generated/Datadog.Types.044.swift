public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudWorkloadSecurityAgentRuleUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CloudWorkloadSecurityAgentRuleUpdateAttributes
        public let type: Datadog.CloudWorkloadSecurityAgentRuleUpdateData.TypeValue
        public var id: String?

        public init(attributes: Datadog.CloudWorkloadSecurityAgentRuleUpdateAttributes, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .agentRule
        }

        private init(attributes: Datadog.CloudWorkloadSecurityAgentRuleUpdateAttributes, type: Datadog.CloudWorkloadSecurityAgentRuleUpdateData.TypeValue, id: String?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.CloudWorkloadSecurityAgentRuleUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CloudWorkloadSecurityAgentRuleUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentRule = "agent_rule"
    }
}
