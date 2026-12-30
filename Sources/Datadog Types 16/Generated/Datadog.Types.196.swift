public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthNMappingRelationshipToRole: Hashable, Sendable, JSON.Coded {
        public var role: Datadog.RelationshipToRole

        public init(role: Datadog.RelationshipToRole) {
            self.role = role
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthNMappingRelationshipToTeam: Hashable, Sendable, JSON.Coded {
        public var team: Datadog.RelationshipToTeam

        public init(team: Datadog.RelationshipToTeam) {
            self.team = team
        }
    }
}
