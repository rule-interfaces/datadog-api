public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgGroupMembershipCreateRelationships: Hashable, Sendable, JSON.Coded {
        public var orgGroup: Datadog.OrgGroupRelationshipToOne

        public init(orgGroup: Datadog.OrgGroupRelationshipToOne) {
            self.orgGroup = orgGroup
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgGroupMembershipUpdateRelationships: Hashable, Sendable, JSON.Coded {
        public var orgGroup: Datadog.OrgGroupRelationshipToOne

        public init(orgGroup: Datadog.OrgGroupRelationshipToOne) {
            self.orgGroup = orgGroup
        }
    }
}
