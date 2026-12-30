public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentTodoCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.IncidentTodoAttributes
        public let type: Datadog.IncidentTodoCreateData.TypeValue

        public init(attributes: Datadog.IncidentTodoAttributes) {
            self.attributes = attributes
            self.type = .incidentTodos
        }

        private init(attributes: Datadog.IncidentTodoAttributes, type: Datadog.IncidentTodoCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.IncidentTodoCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.IncidentTodoCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case incidentTodos = "incident_todos"
    }
}
