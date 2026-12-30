public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamUpdate: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TeamUpdateAttributes
        public let type: Datadog.TeamUpdate.TypeValue
        public var relationships: Datadog.TeamUpdateRelationships?

        public init(attributes: Datadog.TeamUpdateAttributes, relationships: Datadog.TeamUpdateRelationships? = nil) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .team
        }

        private init(attributes: Datadog.TeamUpdateAttributes, type: Datadog.TeamUpdate.TypeValue, relationships: Datadog.TeamUpdateRelationships?) {
            self.attributes = attributes
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.TeamUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TeamUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case team
    }
}
