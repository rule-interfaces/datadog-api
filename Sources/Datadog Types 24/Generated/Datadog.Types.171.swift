public import Datadog_Types_1
public import Datadog_Types_18
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Project: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ProjectAttributes
        public var id: String
        public let type: Datadog.Project.TypeValue
        public var relationships: Datadog.ProjectRelationships?

        public init(attributes: Datadog.ProjectAttributes, id: String, relationships: Datadog.ProjectRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .project
        }

        private init(attributes: Datadog.ProjectAttributes, id: String, type: Datadog.Project.TypeValue, relationships: Datadog.ProjectRelationships?) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.Project.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.Project {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case project
    }
}
