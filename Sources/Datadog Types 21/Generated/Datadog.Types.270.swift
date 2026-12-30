public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_18
public import JSON

extension Datadog {
    public enum ProductAnalyticsBaseQuery: Hashable, Sendable, JSON.Coded {
        indirect case productAnalyticsEventQuery(Datadog.ProductAnalyticsEventQuery)
        indirect case productAnalyticsOccurrenceQuery(Datadog.ProductAnalyticsOccurrenceQuery)
        case other(JSON)
    }
}

extension Datadog.ProductAnalyticsBaseQuery {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["data_source"] == .string("product_analytics") { return .productAnalyticsEventQuery(try Datadog.ProductAnalyticsEventQuery.coder.parse(json: json)) }
                if json.isObject && json["data_source"] == .string("product_analytics_occurrence") {
                    return .productAnalyticsOccurrenceQuery(try Datadog.ProductAnalyticsOccurrenceQuery.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .productAnalyticsEventQuery(let value): try Datadog.ProductAnalyticsEventQuery.coder.json(value)
                case .productAnalyticsOccurrenceQuery(let value): try Datadog.ProductAnalyticsOccurrenceQuery.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
