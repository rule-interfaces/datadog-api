public import Datadog_Types_1
public import Datadog_Types_9
public import JSON

extension Datadog {
    public enum XRayServicesList: Hashable, Sendable, JSON.Coded {
        indirect case xRayServicesIncludeAll(Datadog.XRayServicesIncludeAll)
        indirect case xRayServicesIncludeOnly(Datadog.XRayServicesIncludeOnly)
        case other(JSON)
    }
}

extension Datadog.XRayServicesList {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["include_all"]) { return .xRayServicesIncludeAll(try Datadog.XRayServicesIncludeAll.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["include_only"]) { return .xRayServicesIncludeOnly(try Datadog.XRayServicesIncludeOnly.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .xRayServicesIncludeAll(let value): try Datadog.XRayServicesIncludeAll.coder.json(value)
                case .xRayServicesIncludeOnly(let value): try Datadog.XRayServicesIncludeOnly.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
