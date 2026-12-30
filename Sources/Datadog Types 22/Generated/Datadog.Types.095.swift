public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamConnectionCreateData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.TeamConnectionCreateData.TypeValue
        public var attributes: Datadog.TeamConnectionAttributes?
        public var relationships: Datadog.TeamConnectionRelationships?

        public init(attributes: Datadog.TeamConnectionAttributes? = nil, relationships: Datadog.TeamConnectionRelationships? = nil) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .teamConnection
        }

        private init(type: Datadog.TeamConnectionCreateData.TypeValue, attributes: Datadog.TeamConnectionAttributes?, relationships: Datadog.TeamConnectionRelationships?) {
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }
    }
}

extension Datadog.TeamConnectionCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TeamConnectionCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamConnection = "team_connection"
    }
}
