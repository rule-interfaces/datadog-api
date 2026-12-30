public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudWorkloadSecurityAgentPolicyUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CloudWorkloadSecurityAgentPolicyUpdateAttributes
        public let type: Datadog.CloudWorkloadSecurityAgentPolicyUpdateData.TypeValue
        public var id: String?

        public init(attributes: Datadog.CloudWorkloadSecurityAgentPolicyUpdateAttributes, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .policy
        }

        private init(attributes: Datadog.CloudWorkloadSecurityAgentPolicyUpdateAttributes, type: Datadog.CloudWorkloadSecurityAgentPolicyUpdateData.TypeValue, id: String?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.CloudWorkloadSecurityAgentPolicyUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CloudWorkloadSecurityAgentPolicyUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case policy
    }
}
