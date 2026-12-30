public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_17
public import JSON

extension Datadog {
    public enum ExperimentsCreateMetricV2RequestDataAttributesNumeratorAggregation: Hashable, Sendable, JSON.Coded {
        indirect case experimentsWarehouseMetricAggregationInput(Datadog.ExperimentsWarehouseMetricAggregationInput)
        indirect case experimentsDatadogMetricAggregationInput(Datadog.ExperimentsDatadogMetricAggregationInput)
        case other(JSON)
    }
}

extension Datadog.ExperimentsCreateMetricV2RequestDataAttributesNumeratorAggregation {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["operation", "warehouse_metric_measure"]) {
                    return .experimentsWarehouseMetricAggregationInput(try Datadog.ExperimentsWarehouseMetricAggregationInput.coder.parse(json: json))
                }
                if json.isObject && Datadog.has(json, ["operation", "datadog_metric_measure"]) {
                    return .experimentsDatadogMetricAggregationInput(try Datadog.ExperimentsDatadogMetricAggregationInput.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .experimentsWarehouseMetricAggregationInput(let value): try Datadog.ExperimentsWarehouseMetricAggregationInput.coder.json(value)
                case .experimentsDatadogMetricAggregationInput(let value): try Datadog.ExperimentsDatadogMetricAggregationInput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
