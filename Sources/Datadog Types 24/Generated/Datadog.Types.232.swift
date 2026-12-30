public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_14
public import Datadog_Types_22
public import JSON

extension Datadog {
    public enum Query: Hashable, Sendable, JSON.Coded {
        indirect case actionQuery(Datadog.ActionQuery)
        indirect case dataTransform(Datadog.DataTransform)
        indirect case stateVariable(Datadog.StateVariable)
        case other(JSON)
    }
}

extension Datadog.Query {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("action") { return .actionQuery(try Datadog.ActionQuery.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("dataTransform") { return .dataTransform(try Datadog.DataTransform.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("stateVariable") { return .stateVariable(try Datadog.StateVariable.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .actionQuery(let value): try Datadog.ActionQuery.coder.json(value)
                case .dataTransform(let value): try Datadog.DataTransform.coder.json(value)
                case .stateVariable(let value): try Datadog.StateVariable.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
