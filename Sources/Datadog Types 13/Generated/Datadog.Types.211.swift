public import Datadog_Types_1
public import Datadog_Types_6
public import JSON

extension Datadog {
    public enum ProductAnalyticsJourneyTarget: Hashable, Sendable, JSON.Coded {
        indirect case productAnalyticsJourneyNodeTarget(Datadog.ProductAnalyticsJourneyNodeTarget)
        indirect case productAnalyticsJourneyPathTarget(Datadog.ProductAnalyticsJourneyPathTarget)
        case other(JSON)
    }
}

extension Datadog.ProductAnalyticsJourneyTarget {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("path") { return .productAnalyticsJourneyPathTarget(try Datadog.ProductAnalyticsJourneyPathTarget.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("node") { return .productAnalyticsJourneyNodeTarget(try Datadog.ProductAnalyticsJourneyNodeTarget.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .productAnalyticsJourneyNodeTarget(let value): try Datadog.ProductAnalyticsJourneyNodeTarget.coder.json(value)
                case .productAnalyticsJourneyPathTarget(let value): try Datadog.ProductAnalyticsJourneyPathTarget.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
