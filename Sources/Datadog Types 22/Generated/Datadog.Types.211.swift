public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserTeam: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.UserTeam.TypeValue
        public var attributes: Datadog.UserTeamAttributes?
        public var relationships: Datadog.UserTeamRelationships?

        public init(id: String, attributes: Datadog.UserTeamAttributes? = nil, relationships: Datadog.UserTeamRelationships? = nil) {
            self.id = id
            self.attributes = attributes
            self.relationships = relationships
            self.type = .teamMemberships
        }

        private init(id: String, type: Datadog.UserTeam.TypeValue, attributes: Datadog.UserTeamAttributes?, relationships: Datadog.UserTeamRelationships?) {
            self.id = id
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }
    }
}

extension Datadog.UserTeam.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UserTeam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMemberships = "team_memberships"
    }
}
