public import Datadog_Types_1
public import JSON

extension Datadog {
    public enum CIAppAggregateBucketValue: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case list([Datadog.CIAppAggregateBucketValueTimeseriesPoint])
        case other(JSON)
    }
}

extension Datadog.CIAppAggregateBucketValue {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Datadog.CIAppAggregateBucketValueTimeseriesPoint.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .list(let value): try JSON.Array(Datadog.CIAppAggregateBucketValueTimeseriesPoint.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}
