public import Coder
public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_7
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusPageEmailAccessPolicyData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.StatusPageEmailAccessPolicyDataAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var relationships: Datadog.StatusPageEmailAccessPolicyDataRelationships
        public let type: Datadog.StatusPageEmailAccessPolicyData.TypeValue

        public init(attributes: Datadog.StatusPageEmailAccessPolicyDataAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, relationships: Datadog.StatusPageEmailAccessPolicyDataRelationships) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .emailAccessPolicies
        }

        private init(
            attributes: Datadog.StatusPageEmailAccessPolicyDataAttributes,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            relationships: Datadog.StatusPageEmailAccessPolicyDataRelationships,
            type: Datadog.StatusPageEmailAccessPolicyData.TypeValue
        ) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = type
        }
    }
}

extension Datadog.StatusPageEmailAccessPolicyData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.StatusPageEmailAccessPolicyData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emailAccessPolicies = "email_access_policies"
    }
}
