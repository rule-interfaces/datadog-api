public import Datadog_Types_1
public import Datadog_Types_6
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelationshipToUserTeamPermission: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RelationshipToUserTeamPermissionData?
        public var links: Datadog.TeamRelationshipsLinks?

        public init(data: Datadog.RelationshipToUserTeamPermissionData? = nil, links: Datadog.TeamRelationshipsLinks? = nil) {
            self.data = data
            self.links = links
        }
    }
}
