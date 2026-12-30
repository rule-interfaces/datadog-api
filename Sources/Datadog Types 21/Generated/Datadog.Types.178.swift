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
    public struct OrgGroupPolicyOverrideData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OrgGroupPolicyOverrideAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.OrgGroupPolicyOverrideData.TypeValue
        public var relationships: Datadog.OrgGroupPolicyOverrideRelationships?

        public init(attributes: Datadog.OrgGroupPolicyOverrideAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, relationships: Datadog.OrgGroupPolicyOverrideRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .orgGroupPolicyOverrides
        }

        private init(
            attributes: Datadog.OrgGroupPolicyOverrideAttributes,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Datadog.OrgGroupPolicyOverrideData.TypeValue,
            relationships: Datadog.OrgGroupPolicyOverrideRelationships?
        ) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.OrgGroupPolicyOverrideData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OrgGroupPolicyOverrideData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case orgGroupPolicyOverrides = "org_group_policy_overrides"
    }
}
