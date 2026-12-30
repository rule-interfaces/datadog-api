public import Datadog_Types_1
public import Datadog_Types_6
public import JSON

extension Datadog {
    public enum RecommendationsAggregateBucketValue: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case list([Datadog.RecommendationsAggregateBucketValueTimeseriesPoint])
        case other(JSON)
    }
}

extension Datadog.RecommendationsAggregateBucketValue {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Datadog.RecommendationsAggregateBucketValueTimeseriesPoint.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .list(let value): try JSON.Array(Datadog.RecommendationsAggregateBucketValueTimeseriesPoint.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
