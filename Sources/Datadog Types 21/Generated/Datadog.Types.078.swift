public import Coder
public import Datadog_Types_1
public import Datadog_Types_18
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgGroupMembershipUpdateData: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var relationships: Datadog.OrgGroupMembershipUpdateRelationships
        public let type: Datadog.OrgGroupMembershipUpdateData.TypeValue

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, relationships: Datadog.OrgGroupMembershipUpdateRelationships) {
            self.id = id
            self.relationships = relationships
            self.type = .orgGroupMemberships
        }

        private init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, relationships: Datadog.OrgGroupMembershipUpdateRelationships, type: Datadog.OrgGroupMembershipUpdateData.TypeValue) {
            self.id = id
            self.relationships = relationships
            self.type = type
        }
    }
}

extension Datadog.OrgGroupMembershipUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OrgGroupMembershipUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case orgGroupMemberships = "org_group_memberships"
    }
}
