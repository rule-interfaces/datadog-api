public import Datadog_Types_1
public import JSON

extension Datadog {
    public enum AWSMetricNameFilters: Hashable, Sendable, JSON.Coded {
        indirect case awsMetricNameFiltersIncludeOnly(Datadog.AWSMetricNameFiltersIncludeOnly)
        indirect case awsMetricNameFiltersExcludeOnly(Datadog.AWSMetricNameFiltersExcludeOnly)
        case other(JSON)
    }
}

extension Datadog.AWSMetricNameFilters {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["namespace", "include_only"]) { return .awsMetricNameFiltersIncludeOnly(try Datadog.AWSMetricNameFiltersIncludeOnly.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["namespace", "exclude_only"]) { return .awsMetricNameFiltersExcludeOnly(try Datadog.AWSMetricNameFiltersExcludeOnly.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .awsMetricNameFiltersIncludeOnly(let value): try Datadog.AWSMetricNameFiltersIncludeOnly.coder.json(value)
                case .awsMetricNameFiltersExcludeOnly(let value): try Datadog.AWSMetricNameFiltersExcludeOnly.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
