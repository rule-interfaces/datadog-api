public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgGroupMembershipBulkUpdateRelationships: Hashable, Sendable, JSON.Coded {
        public var sourceOrgGroup: Datadog.OrgGroupRelationshipToOne
        public var targetOrgGroup: Datadog.OrgGroupRelationshipToOne

        public init(sourceOrgGroup: Datadog.OrgGroupRelationshipToOne, targetOrgGroup: Datadog.OrgGroupRelationshipToOne) {
            self.sourceOrgGroup = sourceOrgGroup
            self.targetOrgGroup = targetOrgGroup
        }
    }
}
