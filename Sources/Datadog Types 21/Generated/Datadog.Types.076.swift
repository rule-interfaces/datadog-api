public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgGroupMembershipBulkUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OrgGroupMembershipBulkUpdateAttributes
        public var relationships: Datadog.OrgGroupMembershipBulkUpdateRelationships
        public let type: Datadog.OrgGroupMembershipBulkUpdateData.TypeValue

        public init(attributes: Datadog.OrgGroupMembershipBulkUpdateAttributes, relationships: Datadog.OrgGroupMembershipBulkUpdateRelationships) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .orgGroupMembershipBulkUpdates
        }

        private init(
            attributes: Datadog.OrgGroupMembershipBulkUpdateAttributes,
            relationships: Datadog.OrgGroupMembershipBulkUpdateRelationships,
            type: Datadog.OrgGroupMembershipBulkUpdateData.TypeValue
        ) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = type
        }
    }
}

extension Datadog.OrgGroupMembershipBulkUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OrgGroupMembershipBulkUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case orgGroupMembershipBulkUpdates = "org_group_membership_bulk_updates"
    }
}
