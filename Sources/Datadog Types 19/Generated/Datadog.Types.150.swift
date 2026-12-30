public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentOutreachPolicy: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityAgentOutreachPolicyAttributes
        public var id: String
        public let type: Datadog.SecurityAgentOutreachPolicy.TypeValue

        public init(attributes: Datadog.SecurityAgentOutreachPolicyAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .outreachPolicy
        }

        private init(attributes: Datadog.SecurityAgentOutreachPolicyAttributes, id: String, type: Datadog.SecurityAgentOutreachPolicy.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SecurityAgentOutreachPolicy.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityAgentOutreachPolicy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case outreachPolicy = "outreach_policy"
    }
}
