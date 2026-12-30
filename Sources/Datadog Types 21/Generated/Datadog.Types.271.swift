public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_18
public import JSON

extension Datadog {
    public enum ProductAnalyticsRetentionScope: Hashable, Sendable, JSON.Coded {
        indirect case productAnalyticsRetentionCohortScope(Datadog.ProductAnalyticsRetentionCohortScope)
        indirect case productAnalyticsRetentionReturnPeriodScope(Datadog.ProductAnalyticsRetentionReturnPeriodScope)
        indirect case productAnalyticsRetentionCellScope(Datadog.ProductAnalyticsRetentionCellScope)
        case other(JSON)
    }
}

extension Datadog.ProductAnalyticsRetentionScope {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("cell") { return .productAnalyticsRetentionCellScope(try Datadog.ProductAnalyticsRetentionCellScope.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("cohort") { return .productAnalyticsRetentionCohortScope(try Datadog.ProductAnalyticsRetentionCohortScope.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("return_period") {
                    return .productAnalyticsRetentionReturnPeriodScope(try Datadog.ProductAnalyticsRetentionReturnPeriodScope.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .productAnalyticsRetentionCohortScope(let value): try Datadog.ProductAnalyticsRetentionCohortScope.coder.json(value)
                case .productAnalyticsRetentionReturnPeriodScope(let value): try Datadog.ProductAnalyticsRetentionReturnPeriodScope.coder.json(value)
                case .productAnalyticsRetentionCellScope(let value): try Datadog.ProductAnalyticsRetentionCellScope.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
