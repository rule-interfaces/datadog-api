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
    public struct OrgGroupMembershipData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OrgGroupMembershipAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.OrgGroupMembershipData.TypeValue
        public var relationships: Datadog.OrgGroupMembershipRelationships?

        public init(attributes: Datadog.OrgGroupMembershipAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, relationships: Datadog.OrgGroupMembershipRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .orgGroupMemberships
        }

        private init(
            attributes: Datadog.OrgGroupMembershipAttributes,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Datadog.OrgGroupMembershipData.TypeValue,
            relationships: Datadog.OrgGroupMembershipRelationships?
        ) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.OrgGroupMembershipData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OrgGroupMembershipData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case orgGroupMemberships = "org_group_memberships"
    }
}
