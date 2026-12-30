public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_20
public import Datadog_Types_23
public import Datadog_Types_3
public import JSON

extension Datadog {
    public enum FormulaAndFunctionQueryDefinition: Hashable, Sendable, JSON.Coded {
        indirect case formulaAndFunctionMetricQueryDefinition(Datadog.FormulaAndFunctionMetricQueryDefinition)
        indirect case formulaAndFunctionEventQueryDefinition(Datadog.FormulaAndFunctionEventQueryDefinition)
        indirect case formulaAndFunctionProcessQueryDefinition(Datadog.FormulaAndFunctionProcessQueryDefinition)
        indirect case formulaAndFunctionApmDependencyStatsQueryDefinition(Datadog.FormulaAndFunctionApmDependencyStatsQueryDefinition)
        indirect case formulaAndFunctionApmResourceStatsQueryDefinition(Datadog.FormulaAndFunctionApmResourceStatsQueryDefinition)
        indirect case formulaAndFunctionApmMetricsQueryDefinition(Datadog.FormulaAndFunctionApmMetricsQueryDefinition)
        indirect case formulaAndFunctionSloQueryDefinition(Datadog.FormulaAndFunctionSLOQueryDefinition)
        indirect case formulaAndFunctionCloudCostQueryDefinition(Datadog.FormulaAndFunctionCloudCostQueryDefinition)
        indirect case formulaAndFunctionProductAnalyticsExtendedQueryDefinition(Datadog.FormulaAndFunctionProductAnalyticsExtendedQueryDefinition)
        indirect case formulaAndFunctionUserJourneyQueryDefinition(Datadog.FormulaAndFunctionUserJourneyQueryDefinition)
        indirect case formulaAndFunctionRetentionQueryDefinition(Datadog.FormulaAndFunctionRetentionQueryDefinition)
        case other(JSON)
    }
}

extension Datadog.FormulaAndFunctionQueryDefinition {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["data_source"] == .string("apm_dependency_stats") {
                    return .formulaAndFunctionApmDependencyStatsQueryDefinition(try Datadog.FormulaAndFunctionApmDependencyStatsQueryDefinition.coder.parse(json: json))
                }
                if json.isObject && json["data_source"] == .string("apm_resource_stats") {
                    return .formulaAndFunctionApmResourceStatsQueryDefinition(try Datadog.FormulaAndFunctionApmResourceStatsQueryDefinition.coder.parse(json: json))
                }
                if json.isObject && json["data_source"] == .string("product_analytics_extended") {
                    return .formulaAndFunctionProductAnalyticsExtendedQueryDefinition(try Datadog.FormulaAndFunctionProductAnalyticsExtendedQueryDefinition.coder.parse(json: json))
                }
                if json.isObject && json["data_source"] == .string("product_analytics_journey") {
                    return .formulaAndFunctionUserJourneyQueryDefinition(try Datadog.FormulaAndFunctionUserJourneyQueryDefinition.coder.parse(json: json))
                }
                if json.isObject && json["data_source"] == .string("product_analytics_retention") {
                    return .formulaAndFunctionRetentionQueryDefinition(try Datadog.FormulaAndFunctionRetentionQueryDefinition.coder.parse(json: json))
                }
                if json.isObject && json["data_source"] == .string("metrics") {
                    return .formulaAndFunctionMetricQueryDefinition(try Datadog.FormulaAndFunctionMetricQueryDefinition.coder.parse(json: json))
                }
                if json.isObject && json["data_source"] == .string("apm_metrics") {
                    return .formulaAndFunctionApmMetricsQueryDefinition(try Datadog.FormulaAndFunctionApmMetricsQueryDefinition.coder.parse(json: json))
                }
                if json.isObject && json["data_source"] == .string("slo") { return .formulaAndFunctionSloQueryDefinition(try Datadog.FormulaAndFunctionSLOQueryDefinition.coder.parse(json: json)) }
                if json.isObject && json["data_source"] == .string("cloud_cost") {
                    return .formulaAndFunctionCloudCostQueryDefinition(try Datadog.FormulaAndFunctionCloudCostQueryDefinition.coder.parse(json: json))
                }
                if json.isObject && Datadog.has(json, ["data_source", "compute", "name"]) {
                    return .formulaAndFunctionEventQueryDefinition(try Datadog.FormulaAndFunctionEventQueryDefinition.coder.parse(json: json))
                }
                if json.isObject && Datadog.has(json, ["data_source", "metric", "name"]) {
                    return .formulaAndFunctionProcessQueryDefinition(try Datadog.FormulaAndFunctionProcessQueryDefinition.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .formulaAndFunctionMetricQueryDefinition(let value): try Datadog.FormulaAndFunctionMetricQueryDefinition.coder.json(value)
                case .formulaAndFunctionEventQueryDefinition(let value): try Datadog.FormulaAndFunctionEventQueryDefinition.coder.json(value)
                case .formulaAndFunctionProcessQueryDefinition(let value): try Datadog.FormulaAndFunctionProcessQueryDefinition.coder.json(value)
                case .formulaAndFunctionApmDependencyStatsQueryDefinition(let value): try Datadog.FormulaAndFunctionApmDependencyStatsQueryDefinition.coder.json(value)
                case .formulaAndFunctionApmResourceStatsQueryDefinition(let value): try Datadog.FormulaAndFunctionApmResourceStatsQueryDefinition.coder.json(value)
                case .formulaAndFunctionApmMetricsQueryDefinition(let value): try Datadog.FormulaAndFunctionApmMetricsQueryDefinition.coder.json(value)
                case .formulaAndFunctionSloQueryDefinition(let value): try Datadog.FormulaAndFunctionSLOQueryDefinition.coder.json(value)
                case .formulaAndFunctionCloudCostQueryDefinition(let value): try Datadog.FormulaAndFunctionCloudCostQueryDefinition.coder.json(value)
                case .formulaAndFunctionProductAnalyticsExtendedQueryDefinition(let value): try Datadog.FormulaAndFunctionProductAnalyticsExtendedQueryDefinition.coder.json(value)
                case .formulaAndFunctionUserJourneyQueryDefinition(let value): try Datadog.FormulaAndFunctionUserJourneyQueryDefinition.coder.json(value)
                case .formulaAndFunctionRetentionQueryDefinition(let value): try Datadog.FormulaAndFunctionRetentionQueryDefinition.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
