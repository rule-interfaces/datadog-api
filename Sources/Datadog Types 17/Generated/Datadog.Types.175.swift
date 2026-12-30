public import Datadog_Types_1
public import Datadog_Types_11
public import JSON

extension Datadog {
    public enum ExperimentsCreateMetricV2RequestDataAttributesPercentileAggregation: Hashable, Sendable, JSON.Coded {
        indirect case experimentsWarehousePercentileAggregationInput(Datadog.ExperimentsWarehousePercentileAggregationInput)
        indirect case experimentsDatadogPercentileAggregationInput(Datadog.ExperimentsDatadogPercentileAggregationInput)
        case other(JSON)
    }
}

extension Datadog.ExperimentsCreateMetricV2RequestDataAttributesPercentileAggregation {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["percentile", "warehouse_metric_measure"]) {
                    return .experimentsWarehousePercentileAggregationInput(try Datadog.ExperimentsWarehousePercentileAggregationInput.coder.parse(json: json))
                }
                if json.isObject && Datadog.has(json, ["percentile", "datadog_metric_measure"]) {
                    return .experimentsDatadogPercentileAggregationInput(try Datadog.ExperimentsDatadogPercentileAggregationInput.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .experimentsWarehousePercentileAggregationInput(let value): try Datadog.ExperimentsWarehousePercentileAggregationInput.coder.json(value)
                case .experimentsDatadogPercentileAggregationInput(let value): try Datadog.ExperimentsDatadogPercentileAggregationInput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
