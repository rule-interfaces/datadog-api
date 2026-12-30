public import Datadog_Types_1
public import Datadog_Types_20
public import Datadog_Types_23
public import JSON

extension Datadog {
    public enum ExperimentsCreateMetricV2RequestDataAttributes: Hashable, Sendable, JSON.Coded {
        indirect case experimentsCreateMetricNumeratorAttributes(Datadog.ExperimentsCreateMetricNumeratorAttributes)
        indirect case experimentsCreateMetricPercentileAttributes(Datadog.ExperimentsCreateMetricPercentileAttributes)
        case other(JSON)
    }
}

extension Datadog.ExperimentsCreateMetricV2RequestDataAttributes {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["data_source_type", "desired_change", "name", "numerator_aggregation"]) {
                    return .experimentsCreateMetricNumeratorAttributes(try Datadog.ExperimentsCreateMetricNumeratorAttributes.coder.parse(json: json))
                }
                if json.isObject && Datadog.has(json, ["data_source_type", "desired_change", "name", "percentile_aggregation"]) {
                    return .experimentsCreateMetricPercentileAttributes(try Datadog.ExperimentsCreateMetricPercentileAttributes.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .experimentsCreateMetricNumeratorAttributes(let value): try Datadog.ExperimentsCreateMetricNumeratorAttributes.coder.json(value)
                case .experimentsCreateMetricPercentileAttributes(let value): try Datadog.ExperimentsCreateMetricPercentileAttributes.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
