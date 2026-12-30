public import Datadog_Types_1
public import Datadog_Types_3
public import JSON

extension Datadog {
    public enum ExperimentsWarehouseFilterInput: Hashable, Sendable, JSON.Coded {
        indirect case experimentsPropertyFilterInput(Datadog.ExperimentsPropertyFilterInput)
        indirect case experimentsPropertyNullFilterInput(Datadog.ExperimentsPropertyNullFilterInput)
        indirect case experimentsMeasureComparisonFilterInput(Datadog.ExperimentsMeasureComparisonFilterInput)
        indirect case experimentsMeasureRangeFilterInput(Datadog.ExperimentsMeasureRangeFilterInput)
        indirect case experimentsMeasureNullFilterInput(Datadog.ExperimentsMeasureNullFilterInput)
        case other(JSON)
    }
}

extension Datadog.ExperimentsWarehouseFilterInput {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["operation"] == .string("BETWEEN") { return .experimentsMeasureRangeFilterInput(try Datadog.ExperimentsMeasureRangeFilterInput.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["property_id", "operation", "values"]) {
                    return .experimentsPropertyFilterInput(try Datadog.ExperimentsPropertyFilterInput.coder.parse(json: json))
                }
                if json.isObject && Datadog.has(json, ["measure_id", "operation", "values"]) {
                    return .experimentsMeasureComparisonFilterInput(try Datadog.ExperimentsMeasureComparisonFilterInput.coder.parse(json: json))
                }
                if json.isObject && Datadog.has(json, ["property_id", "operation"]) {
                    return .experimentsPropertyNullFilterInput(try Datadog.ExperimentsPropertyNullFilterInput.coder.parse(json: json))
                }
                if json.isObject && Datadog.has(json, ["measure_id", "operation"]) { return .experimentsMeasureNullFilterInput(try Datadog.ExperimentsMeasureNullFilterInput.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .experimentsPropertyFilterInput(let value): try Datadog.ExperimentsPropertyFilterInput.coder.json(value)
                case .experimentsPropertyNullFilterInput(let value): try Datadog.ExperimentsPropertyNullFilterInput.coder.json(value)
                case .experimentsMeasureComparisonFilterInput(let value): try Datadog.ExperimentsMeasureComparisonFilterInput.coder.json(value)
                case .experimentsMeasureRangeFilterInput(let value): try Datadog.ExperimentsMeasureRangeFilterInput.coder.json(value)
                case .experimentsMeasureNullFilterInput(let value): try Datadog.ExperimentsMeasureNullFilterInput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
