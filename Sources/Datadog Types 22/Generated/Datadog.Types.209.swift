public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamConnection: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.TeamConnection.TypeValue
        public var attributes: Datadog.TeamConnectionAttributes?
        public var relationships: Datadog.TeamConnectionRelationships?

        public init(id: String, attributes: Datadog.TeamConnectionAttributes? = nil, relationships: Datadog.TeamConnectionRelationships? = nil) {
            self.id = id
            self.attributes = attributes
            self.relationships = relationships
            self.type = .teamConnection
        }

        private init(id: String, type: Datadog.TeamConnection.TypeValue, attributes: Datadog.TeamConnectionAttributes?, relationships: Datadog.TeamConnectionRelationships?) {
            self.id = id
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }
    }
}

extension Datadog.TeamConnection.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TeamConnection {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamConnection = "team_connection"
    }
}
