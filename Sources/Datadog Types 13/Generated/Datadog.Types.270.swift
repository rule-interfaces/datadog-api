public import Datadog_Types_1
public import Datadog_Types_6
public import JSON

extension Datadog {
    public enum ProductAnalyticsRetentionCohortTarget: Hashable, Sendable, JSON.Coded {
        indirect case productAnalyticsRetentionIndexTarget(Datadog.ProductAnalyticsRetentionIndexTarget)
        indirect case productAnalyticsRetentionAggregationTarget(Datadog.ProductAnalyticsRetentionAggregationTarget)
        case other(JSON)
    }
}

extension Datadog.ProductAnalyticsRetentionCohortTarget {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("index") { return .productAnalyticsRetentionIndexTarget(try Datadog.ProductAnalyticsRetentionIndexTarget.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("aggregation") {
                    return .productAnalyticsRetentionAggregationTarget(try Datadog.ProductAnalyticsRetentionAggregationTarget.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .productAnalyticsRetentionIndexTarget(let value): try Datadog.ProductAnalyticsRetentionIndexTarget.coder.json(value)
                case .productAnalyticsRetentionAggregationTarget(let value): try Datadog.ProductAnalyticsRetentionAggregationTarget.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
