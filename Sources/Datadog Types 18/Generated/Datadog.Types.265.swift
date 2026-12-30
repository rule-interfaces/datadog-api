public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_6
public import JSON

extension Datadog {
    public enum ProductAnalyticsRetentionTimeInterval: Hashable, Sendable, JSON.Coded {
        indirect case productAnalyticsRetentionCalendarTimeInterval(Datadog.ProductAnalyticsRetentionCalendarTimeInterval)
        indirect case productAnalyticsRetentionFixedTimeInterval(Datadog.ProductAnalyticsRetentionFixedTimeInterval)
        case other(JSON)
    }
}

extension Datadog.ProductAnalyticsRetentionTimeInterval {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("fixed") {
                    return .productAnalyticsRetentionFixedTimeInterval(try Datadog.ProductAnalyticsRetentionFixedTimeInterval.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("calendar") {
                    return .productAnalyticsRetentionCalendarTimeInterval(try Datadog.ProductAnalyticsRetentionCalendarTimeInterval.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .productAnalyticsRetentionCalendarTimeInterval(let value): try Datadog.ProductAnalyticsRetentionCalendarTimeInterval.coder.json(value)
                case .productAnalyticsRetentionFixedTimeInterval(let value): try Datadog.ProductAnalyticsRetentionFixedTimeInterval.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
