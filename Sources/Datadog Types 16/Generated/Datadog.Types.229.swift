public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_9
public import JSON

extension Datadog {
    public enum EventPayloadAttributes: Hashable, Sendable, JSON.Coded {
        indirect case changeEventCustomAttributes(Datadog.ChangeEventCustomAttributes)
        indirect case alertEventCustomAttributes(Datadog.AlertEventCustomAttributes)
        case other(JSON)
    }
}

extension Datadog.EventPayloadAttributes {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["changed_resource"]) { return .changeEventCustomAttributes(try Datadog.ChangeEventCustomAttributes.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["status"]) { return .alertEventCustomAttributes(try Datadog.AlertEventCustomAttributes.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .changeEventCustomAttributes(let value): try Datadog.ChangeEventCustomAttributes.coder.json(value)
                case .alertEventCustomAttributes(let value): try Datadog.AlertEventCustomAttributes.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
