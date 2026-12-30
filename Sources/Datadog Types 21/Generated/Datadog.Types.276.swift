public import Datadog_Types_1
public import Datadog_Types_18
public import Datadog_Types_5
public import JSON

extension Datadog {
    public enum MonitorFormulaAndFunctionAggregateBaseQuery: Hashable, Sendable, JSON.Coded {
        indirect case monitorFormulaAndFunctionEventQueryDefinition(Datadog.MonitorFormulaAndFunctionEventQueryDefinition)
        indirect case monitorFormulaAndFunctionMetricsQueryDefinition(Datadog.MonitorFormulaAndFunctionMetricsQueryDefinition)
        case other(JSON)
    }
}

extension Datadog.MonitorFormulaAndFunctionAggregateBaseQuery {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["data_source", "compute", "name"]) {
                    return .monitorFormulaAndFunctionEventQueryDefinition(try Datadog.MonitorFormulaAndFunctionEventQueryDefinition.coder.parse(json: json))
                }
                if json.isObject && Datadog.has(json, ["data_source", "query"]) {
                    return .monitorFormulaAndFunctionMetricsQueryDefinition(try Datadog.MonitorFormulaAndFunctionMetricsQueryDefinition.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .monitorFormulaAndFunctionEventQueryDefinition(let value): try Datadog.MonitorFormulaAndFunctionEventQueryDefinition.coder.json(value)
                case .monitorFormulaAndFunctionMetricsQueryDefinition(let value): try Datadog.MonitorFormulaAndFunctionMetricsQueryDefinition.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
