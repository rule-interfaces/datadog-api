public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgGroupMembershipCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OrgGroupMembershipCreateAttributes
        public var relationships: Datadog.OrgGroupMembershipCreateRelationships
        public let type: Datadog.OrgGroupMembershipCreateData.TypeValue

        public init(attributes: Datadog.OrgGroupMembershipCreateAttributes, relationships: Datadog.OrgGroupMembershipCreateRelationships) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .orgGroupMemberships
        }

        private init(attributes: Datadog.OrgGroupMembershipCreateAttributes, relationships: Datadog.OrgGroupMembershipCreateRelationships, type: Datadog.OrgGroupMembershipCreateData.TypeValue) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = type
        }
    }
}

extension Datadog.OrgGroupMembershipCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OrgGroupMembershipCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case orgGroupMemberships = "org_group_memberships"
    }
}
