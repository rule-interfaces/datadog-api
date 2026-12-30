public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Team: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TeamAttributes
        public var id: String
        public let type: Datadog.Team.TypeValue
        public var relationships: Datadog.TeamRelationships?

        public init(attributes: Datadog.TeamAttributes, id: String, relationships: Datadog.TeamRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .team
        }

        private init(attributes: Datadog.TeamAttributes, id: String, type: Datadog.Team.TypeValue, relationships: Datadog.TeamRelationships?) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.Team.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.Team {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case team
    }
}
