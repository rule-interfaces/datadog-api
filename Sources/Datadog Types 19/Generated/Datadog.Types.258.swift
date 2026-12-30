public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_9
public import JSON

extension Datadog {
    public enum V2EventAttributesAttributes: Hashable, Sendable, JSON.Coded {
        indirect case changeEventAttributes(Datadog.ChangeEventAttributes)
        indirect case alertEventAttributes(Datadog.AlertEventAttributes)
        case other(JSON)
    }
}

extension Datadog.V2EventAttributesAttributes {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["changed_resource"]) { return .changeEventAttributes(try Datadog.ChangeEventAttributes.coder.parse(json: json)) }
                if json.isObject { return .alertEventAttributes(try Datadog.AlertEventAttributes.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .changeEventAttributes(let value): try Datadog.ChangeEventAttributes.coder.json(value)
                case .alertEventAttributes(let value): try Datadog.AlertEventAttributes.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
