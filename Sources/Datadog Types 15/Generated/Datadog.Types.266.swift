public import Datadog_Types_1
public import Datadog_Types_9
public import JSON

extension Datadog {
    public enum ActionQueryMockedOutputs: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case actionQueryMockedOutputsObject(Datadog.ActionQueryMockedOutputsObject)
        case other(JSON)
    }
}

extension Datadog.ActionQueryMockedOutputs {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["enabled"]) { return .actionQueryMockedOutputsObject(try Datadog.ActionQueryMockedOutputsObject.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .actionQueryMockedOutputsObject(let value): try Datadog.ActionQueryMockedOutputsObject.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
