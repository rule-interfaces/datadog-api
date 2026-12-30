public import Datadog_Types_1
public import Datadog_Types_20
public import Datadog_Types_3
public import JSON

extension Datadog {
    public enum DistributionWidgetHistogramRequestQuery: Hashable, Sendable, JSON.Coded {
        indirect case formulaAndFunctionMetricQueryDefinition(Datadog.FormulaAndFunctionMetricQueryDefinition)
        indirect case formulaAndFunctionEventQueryDefinition(Datadog.FormulaAndFunctionEventQueryDefinition)
        indirect case formulaAndFunctionApmResourceStatsQueryDefinition(Datadog.FormulaAndFunctionApmResourceStatsQueryDefinition)
        indirect case formulaAndFunctionApmMetricsQueryDefinition(Datadog.FormulaAndFunctionApmMetricsQueryDefinition)
        case other(JSON)
    }
}

extension Datadog.DistributionWidgetHistogramRequestQuery {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["data_source"] == .string("apm_resource_stats") {
                    return .formulaAndFunctionApmResourceStatsQueryDefinition(try Datadog.FormulaAndFunctionApmResourceStatsQueryDefinition.coder.parse(json: json))
                }
                if json.isObject && json["data_source"] == .string("metrics") {
                    return .formulaAndFunctionMetricQueryDefinition(try Datadog.FormulaAndFunctionMetricQueryDefinition.coder.parse(json: json))
                }
                if json.isObject && json["data_source"] == .string("apm_metrics") {
                    return .formulaAndFunctionApmMetricsQueryDefinition(try Datadog.FormulaAndFunctionApmMetricsQueryDefinition.coder.parse(json: json))
                }
                if json.isObject && Datadog.has(json, ["data_source", "compute", "name"]) {
                    return .formulaAndFunctionEventQueryDefinition(try Datadog.FormulaAndFunctionEventQueryDefinition.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .formulaAndFunctionMetricQueryDefinition(let value): try Datadog.FormulaAndFunctionMetricQueryDefinition.coder.json(value)
                case .formulaAndFunctionEventQueryDefinition(let value): try Datadog.FormulaAndFunctionEventQueryDefinition.coder.json(value)
                case .formulaAndFunctionApmResourceStatsQueryDefinition(let value): try Datadog.FormulaAndFunctionApmResourceStatsQueryDefinition.coder.json(value)
                case .formulaAndFunctionApmMetricsQueryDefinition(let value): try Datadog.FormulaAndFunctionApmMetricsQueryDefinition.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
