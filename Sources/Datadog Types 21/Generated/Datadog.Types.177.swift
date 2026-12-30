public import Coder
public import Datadog_Types_1
public import Datadog_Types_18
public import Datadog_Types_6
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgGroupPolicyData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OrgGroupPolicyAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.OrgGroupPolicyData.TypeValue
        public var relationships: Datadog.OrgGroupPolicyRelationships?

        public init(attributes: Datadog.OrgGroupPolicyAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, relationships: Datadog.OrgGroupPolicyRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .orgGroupPolicies
        }

        private init(
            attributes: Datadog.OrgGroupPolicyAttributes,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Datadog.OrgGroupPolicyData.TypeValue,
            relationships: Datadog.OrgGroupPolicyRelationships?
        ) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.OrgGroupPolicyData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OrgGroupPolicyData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case orgGroupPolicies = "org_group_policies"
    }
}
