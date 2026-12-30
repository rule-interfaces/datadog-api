public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserTeamCreate: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.UserTeamCreate.TypeValue
        public var attributes: Datadog.UserTeamAttributes?
        public var relationships: Datadog.UserTeamRelationships?

        public init(attributes: Datadog.UserTeamAttributes? = nil, relationships: Datadog.UserTeamRelationships? = nil) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .teamMemberships
        }

        private init(type: Datadog.UserTeamCreate.TypeValue, attributes: Datadog.UserTeamAttributes?, relationships: Datadog.UserTeamRelationships?) {
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }
    }
}

extension Datadog.UserTeamCreate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UserTeamCreate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamMemberships = "team_memberships"
    }
}
