public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_18
public import JSON

extension Datadog {
    public enum MonitorFormulaAndFunctionAggregateAugmentQuery: Hashable, Sendable, JSON.Coded {
        indirect case monitorFormulaAndFunctionEventQueryDefinition(Datadog.MonitorFormulaAndFunctionEventQueryDefinition)
        indirect case monitorFormulaAndFunctionReferenceTableQueryDefinition(Datadog.MonitorFormulaAndFunctionReferenceTableQueryDefinition)
        case other(JSON)
    }
}

extension Datadog.MonitorFormulaAndFunctionAggregateAugmentQuery {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["data_source"] == .string("reference_table") {
                    return .monitorFormulaAndFunctionReferenceTableQueryDefinition(try Datadog.MonitorFormulaAndFunctionReferenceTableQueryDefinition.coder.parse(json: json))
                }
                if json.isObject && Datadog.has(json, ["data_source", "compute", "name"]) {
                    return .monitorFormulaAndFunctionEventQueryDefinition(try Datadog.MonitorFormulaAndFunctionEventQueryDefinition.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .monitorFormulaAndFunctionEventQueryDefinition(let value): try Datadog.MonitorFormulaAndFunctionEventQueryDefinition.coder.json(value)
                case .monitorFormulaAndFunctionReferenceTableQueryDefinition(let value): try Datadog.MonitorFormulaAndFunctionReferenceTableQueryDefinition.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
