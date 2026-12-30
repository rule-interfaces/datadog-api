public import Datadog_Types_1
public import Datadog_Types_2
public import JSON

extension Datadog {
    public enum EntityV3APISpecInterface: Hashable, Sendable, JSON.Coded {
        indirect case entityV3ApiSpecInterfaceFileRef(Datadog.EntityV3APISpecInterfaceFileRef)
        indirect case entityV3ApiSpecInterfaceDefinition(Datadog.EntityV3APISpecInterfaceDefinition)
        case other(JSON)
    }
}

extension Datadog.EntityV3APISpecInterface {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["fileRef"]) { return .entityV3ApiSpecInterfaceFileRef(try Datadog.EntityV3APISpecInterfaceFileRef.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["definition"]) { return .entityV3ApiSpecInterfaceDefinition(try Datadog.EntityV3APISpecInterfaceDefinition.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .entityV3ApiSpecInterfaceFileRef(let value): try Datadog.EntityV3APISpecInterfaceFileRef.coder.json(value)
                case .entityV3ApiSpecInterfaceDefinition(let value): try Datadog.EntityV3APISpecInterfaceDefinition.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
