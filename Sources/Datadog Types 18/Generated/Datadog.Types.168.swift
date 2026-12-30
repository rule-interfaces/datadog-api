public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgConnectionRelationships: Hashable, Sendable, JSON.Coded {
        public var createdBy: Datadog.OrgConnectionUserRelationship?
        public var sinkOrg: Datadog.OrgConnectionOrgRelationship?
        public var sourceOrg: Datadog.OrgConnectionOrgRelationship?

        public init(createdBy: Datadog.OrgConnectionUserRelationship? = nil, sinkOrg: Datadog.OrgConnectionOrgRelationship? = nil, sourceOrg: Datadog.OrgConnectionOrgRelationship? = nil) {
            self.createdBy = createdBy
            self.sinkOrg = sinkOrg
            self.sourceOrg = sourceOrg
        }
    }
}
