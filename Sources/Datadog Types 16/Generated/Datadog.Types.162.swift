import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudWorkloadSecurityAgentPolicyData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.CloudWorkloadSecurityAgentPolicyData.TypeValue.policy)
        public let type: Datadog.CloudWorkloadSecurityAgentPolicyData.TypeValue
        public var attributes: Datadog.CloudWorkloadSecurityAgentPolicyAttributes?
        public var id: String?

        public init(attributes: Datadog.CloudWorkloadSecurityAgentPolicyAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .policy
        }

        private init(type: Datadog.CloudWorkloadSecurityAgentPolicyData.TypeValue, attributes: Datadog.CloudWorkloadSecurityAgentPolicyAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.CloudWorkloadSecurityAgentPolicyData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CloudWorkloadSecurityAgentPolicyData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case policy
    }
}
