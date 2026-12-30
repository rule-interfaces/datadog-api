public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgGroupPolicyOverrideCreateRelationships: Hashable, Sendable, JSON.Coded {
        public var orgGroup: Datadog.OrgGroupRelationshipToOne
        public var orgGroupPolicy: Datadog.OrgGroupPolicyRelationshipToOne

        public init(orgGroup: Datadog.OrgGroupRelationshipToOne, orgGroupPolicy: Datadog.OrgGroupPolicyRelationshipToOne) {
            self.orgGroup = orgGroup
            self.orgGroupPolicy = orgGroupPolicy
        }
    }
}
