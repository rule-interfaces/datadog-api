public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamCreate: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TeamCreateAttributes
        public let type: Datadog.TeamCreate.TypeValue
        public var relationships: Datadog.TeamCreateRelationships?

        public init(attributes: Datadog.TeamCreateAttributes, relationships: Datadog.TeamCreateRelationships? = nil) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .team
        }

        private init(attributes: Datadog.TeamCreateAttributes, type: Datadog.TeamCreate.TypeValue, relationships: Datadog.TeamCreateRelationships?) {
            self.attributes = attributes
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.TeamCreate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TeamCreate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case team
    }
}
