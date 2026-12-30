public import Datadog_Types_1
public import JSON

extension Datadog {
    public enum AWSRegions: Hashable, Sendable, JSON.Coded {
        indirect case awsRegionsIncludeAll(Datadog.AWSRegionsIncludeAll)
        indirect case awsRegionsIncludeOnly(Datadog.AWSRegionsIncludeOnly)
        case other(JSON)
    }
}

extension Datadog.AWSRegions {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["include_all"]) { return .awsRegionsIncludeAll(try Datadog.AWSRegionsIncludeAll.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["include_only"]) { return .awsRegionsIncludeOnly(try Datadog.AWSRegionsIncludeOnly.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .awsRegionsIncludeAll(let value): try Datadog.AWSRegionsIncludeAll.coder.json(value)
                case .awsRegionsIncludeOnly(let value): try Datadog.AWSRegionsIncludeOnly.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
