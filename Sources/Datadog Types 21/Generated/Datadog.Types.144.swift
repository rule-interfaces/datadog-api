public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentTodoResponseData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.IncidentTodoResponseData.TypeValue
        public var attributes: Datadog.IncidentTodoAttributes?
        public var relationships: Datadog.IncidentTodoRelationships?

        public init(id: String, attributes: Datadog.IncidentTodoAttributes? = nil, relationships: Datadog.IncidentTodoRelationships? = nil) {
            self.id = id
            self.attributes = attributes
            self.relationships = relationships
            self.type = .incidentTodos
        }

        private init(id: String, type: Datadog.IncidentTodoResponseData.TypeValue, attributes: Datadog.IncidentTodoAttributes?, relationships: Datadog.IncidentTodoRelationships?) {
            self.id = id
            self.type = type
            self.attributes = attributes
            self.relationships = relationships
        }
    }
}

extension Datadog.IncidentTodoResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentTodoResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentTodos = "incident_todos"
    }
}
