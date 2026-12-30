public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentOutreachDomainAddRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityAgentOutreachDomainAddRequestDataAttributes
        public let type: Datadog.SecurityAgentOutreachDomainAddRequestData.TypeValue

        public init(attributes: Datadog.SecurityAgentOutreachDomainAddRequestDataAttributes) {
            self.attributes = attributes
            self.type = .outreachPolicyDomainAdd
        }

        private init(attributes: Datadog.SecurityAgentOutreachDomainAddRequestDataAttributes, type: Datadog.SecurityAgentOutreachDomainAddRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.SecurityAgentOutreachDomainAddRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityAgentOutreachDomainAddRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case outreachPolicyDomainAdd = "outreach_policy_domain_add"
    }
}
