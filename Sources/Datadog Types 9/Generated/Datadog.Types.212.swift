public import Datadog_Types_1
public import JSON

extension Datadog {
    public enum AWSNamespaceFilters: Hashable, Sendable, JSON.Coded {
        indirect case awsNamespaceFiltersExcludeOnly(Datadog.AWSNamespaceFiltersExcludeOnly)
        indirect case awsNamespaceFiltersIncludeOnly(Datadog.AWSNamespaceFiltersIncludeOnly)
        case other(JSON)
    }
}

extension Datadog.AWSNamespaceFilters {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["exclude_only"]) { return .awsNamespaceFiltersExcludeOnly(try Datadog.AWSNamespaceFiltersExcludeOnly.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["include_only"]) { return .awsNamespaceFiltersIncludeOnly(try Datadog.AWSNamespaceFiltersIncludeOnly.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .awsNamespaceFiltersExcludeOnly(let value): try Datadog.AWSNamespaceFiltersExcludeOnly.coder.json(value)
                case .awsNamespaceFiltersIncludeOnly(let value): try Datadog.AWSNamespaceFiltersIncludeOnly.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
