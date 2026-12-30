import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudWorkloadSecurityAgentRuleData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.CloudWorkloadSecurityAgentRuleData.TypeValue.agentRule)
        public let type: Datadog.CloudWorkloadSecurityAgentRuleData.TypeValue
        public var attributes: Datadog.CloudWorkloadSecurityAgentRuleAttributes?
        public var id: String?

        public init(attributes: Datadog.CloudWorkloadSecurityAgentRuleAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .agentRule
        }

        private init(type: Datadog.CloudWorkloadSecurityAgentRuleData.TypeValue, attributes: Datadog.CloudWorkloadSecurityAgentRuleAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.CloudWorkloadSecurityAgentRuleData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CloudWorkloadSecurityAgentRuleData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentRule = "agent_rule"
    }
}
