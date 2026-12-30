public import Datadog_Types_1
public import Datadog_Types_4
public import JSON

extension Datadog {
    public enum IncidentTodoAssignee: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case incidentTodoAnonymousAssignee(Datadog.IncidentTodoAnonymousAssignee)
        case other(JSON)
    }
}

extension Datadog.IncidentTodoAssignee {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["id", "icon", "name", "source"]) { return .incidentTodoAnonymousAssignee(try Datadog.IncidentTodoAnonymousAssignee.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .incidentTodoAnonymousAssignee(let value): try Datadog.IncidentTodoAnonymousAssignee.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
