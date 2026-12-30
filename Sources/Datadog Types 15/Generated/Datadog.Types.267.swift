public import Datadog_Types_1
public import Datadog_Types_9
public import JSON

extension Datadog {
    public enum ActionQuerySpec: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case actionQuerySpecObject(Datadog.ActionQuerySpecObject)
        case other(JSON)
    }
}

extension Datadog.ActionQuerySpec {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["fqn"]) { return .actionQuerySpecObject(try Datadog.ActionQuerySpecObject.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .actionQuerySpecObject(let value): try Datadog.ActionQuerySpecObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
