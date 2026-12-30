public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgConnectionCreateRelationships: Hashable, Sendable, JSON.Coded {
        public var sinkOrg: Datadog.OrgConnectionOrgRelationship

        public init(sinkOrg: Datadog.OrgConnectionOrgRelationship) {
            self.sinkOrg = sinkOrg
        }
    }
}
