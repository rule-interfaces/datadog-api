public import Datadog_Types_1
public import Datadog_Types_4
public import JSON

extension Datadog {
    public enum UpsertCatalogKindRequest: Hashable, Sendable, JSON.Coded {
        indirect case kindObj(Datadog.KindObj)
        indirect case text(String)
        case other(JSON)
    }
}

extension Datadog.UpsertCatalogKindRequest {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["kind"]) { return .kindObj(try Datadog.KindObj.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .kindObj(let value): try Datadog.KindObj.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
