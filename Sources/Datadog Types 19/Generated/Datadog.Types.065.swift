public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentOutreachRulesUpdateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityAgentOutreachRulesUpdateAttributes
        public let type: Datadog.SecurityAgentOutreachRulesUpdateRequestData.TypeValue

        public init(attributes: Datadog.SecurityAgentOutreachRulesUpdateAttributes) {
            self.attributes = attributes
            self.type = .outreachPolicyRulesUpdate
        }

        private init(attributes: Datadog.SecurityAgentOutreachRulesUpdateAttributes, type: Datadog.SecurityAgentOutreachRulesUpdateRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.SecurityAgentOutreachRulesUpdateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityAgentOutreachRulesUpdateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case outreachPolicyRulesUpdate = "outreach_policy_rules_update"
    }
}
