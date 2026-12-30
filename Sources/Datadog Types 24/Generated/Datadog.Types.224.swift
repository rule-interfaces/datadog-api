public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_18
public import Datadog_Types_21
public import Datadog_Types_23
public import Datadog_Types_5
public import JSON

extension Datadog {
    public enum MonitorFormulaAndFunctionQueryDefinition: Hashable, Sendable, JSON.Coded {
        indirect case monitorFormulaAndFunctionEventQueryDefinition(Datadog.MonitorFormulaAndFunctionEventQueryDefinition)
        indirect case monitorFormulaAndFunctionCostQueryDefinition(Datadog.MonitorFormulaAndFunctionCostQueryDefinition)
        indirect case monitorFormulaAndFunctionDataQualityQueryDefinition(Datadog.MonitorFormulaAndFunctionDataQualityQueryDefinition)
        indirect case monitorFormulaAndFunctionDataJobsQueryDefinition(Datadog.MonitorFormulaAndFunctionDataJobsQueryDefinition)
        indirect case monitorFormulaAndFunctionAggregateAugmentedQueryDefinition(Datadog.MonitorFormulaAndFunctionAggregateAugmentedQueryDefinition)
        indirect case monitorFormulaAndFunctionAggregateFilteredQueryDefinition(Datadog.MonitorFormulaAndFunctionAggregateFilteredQueryDefinition)
        indirect case monitorFormulaAndFunctionMetricQueryDefinition(Datadog.MonitorFormulaAndFunctionMetricQueryDefinition)
        case other(JSON)
    }
}

extension Datadog.MonitorFormulaAndFunctionQueryDefinition {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["data_source"] == .string("aggregate_augmented_query") {
                    return .monitorFormulaAndFunctionAggregateAugmentedQueryDefinition(try Datadog.MonitorFormulaAndFunctionAggregateAugmentedQueryDefinition.coder.parse(json: json))
                }
                if json.isObject && json["data_source"] == .string("data_quality_metrics") {
                    return .monitorFormulaAndFunctionDataQualityQueryDefinition(try Datadog.MonitorFormulaAndFunctionDataQualityQueryDefinition.coder.parse(json: json))
                }
                if json.isObject && json["data_source"] == .string("aggregate_filtered_query") {
                    return .monitorFormulaAndFunctionAggregateFilteredQueryDefinition(try Datadog.MonitorFormulaAndFunctionAggregateFilteredQueryDefinition.coder.parse(json: json))
                }
                if json.isObject && json["data_source"] == .string("metrics") {
                    return .monitorFormulaAndFunctionMetricQueryDefinition(try Datadog.MonitorFormulaAndFunctionMetricQueryDefinition.coder.parse(json: json))
                }
                if json.isObject && Datadog.has(json, ["name", "jobs_query", "job_type", "query_dialect"]) {
                    return .monitorFormulaAndFunctionDataJobsQueryDefinition(try Datadog.MonitorFormulaAndFunctionDataJobsQueryDefinition.coder.parse(json: json))
                }
                if json.isObject && Datadog.has(json, ["data_source", "compute", "name"]) {
                    return .monitorFormulaAndFunctionEventQueryDefinition(try Datadog.MonitorFormulaAndFunctionEventQueryDefinition.coder.parse(json: json))
                }
                if json.isObject && Datadog.has(json, ["name", "data_source", "query"]) {
                    return .monitorFormulaAndFunctionCostQueryDefinition(try Datadog.MonitorFormulaAndFunctionCostQueryDefinition.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .monitorFormulaAndFunctionEventQueryDefinition(let value): try Datadog.MonitorFormulaAndFunctionEventQueryDefinition.coder.json(value)
                case .monitorFormulaAndFunctionCostQueryDefinition(let value): try Datadog.MonitorFormulaAndFunctionCostQueryDefinition.coder.json(value)
                case .monitorFormulaAndFunctionDataQualityQueryDefinition(let value): try Datadog.MonitorFormulaAndFunctionDataQualityQueryDefinition.coder.json(value)
                case .monitorFormulaAndFunctionDataJobsQueryDefinition(let value): try Datadog.MonitorFormulaAndFunctionDataJobsQueryDefinition.coder.json(value)
                case .monitorFormulaAndFunctionAggregateAugmentedQueryDefinition(let value): try Datadog.MonitorFormulaAndFunctionAggregateAugmentedQueryDefinition.coder.json(value)
                case .monitorFormulaAndFunctionAggregateFilteredQueryDefinition(let value): try Datadog.MonitorFormulaAndFunctionAggregateFilteredQueryDefinition.coder.json(value)
                case .monitorFormulaAndFunctionMetricQueryDefinition(let value): try Datadog.MonitorFormulaAndFunctionMetricQueryDefinition.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
