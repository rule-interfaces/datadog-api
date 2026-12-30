public import Datadog_Types_1
public import Datadog_Types_23
public import JSON

extension Datadog {
    public enum UpsertCatalogEntityRequest: Hashable, Sendable, JSON.Coded {
        indirect case entityV3(Datadog.EntityV3)
        indirect case text(String)
        case other(JSON)
    }
}

extension Datadog.UpsertCatalogEntityRequest {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .entityV3(try Datadog.EntityV3.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .entityV3(let value): try Datadog.EntityV3.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
