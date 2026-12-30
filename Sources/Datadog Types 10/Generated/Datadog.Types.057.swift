public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudWorkloadSecurityAgentPolicyCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CloudWorkloadSecurityAgentPolicyCreateAttributes
        public let type: Datadog.CloudWorkloadSecurityAgentPolicyCreateData.TypeValue

        public init(attributes: Datadog.CloudWorkloadSecurityAgentPolicyCreateAttributes) {
            self.attributes = attributes
            self.type = .policy
        }

        private init(attributes: Datadog.CloudWorkloadSecurityAgentPolicyCreateAttributes, type: Datadog.CloudWorkloadSecurityAgentPolicyCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CloudWorkloadSecurityAgentPolicyCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CloudWorkloadSecurityAgentPolicyCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case policy
    }
}
