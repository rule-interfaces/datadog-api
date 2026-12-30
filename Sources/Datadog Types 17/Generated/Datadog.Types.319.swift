public import Datadog_Types_1
public import Datadog_Types_11
public import JSON

extension Datadog {
    public enum FormulaAndFunctionEventQueryGroupByConfig: Hashable, Sendable, JSON.Coded {
        indirect case list([Datadog.FormulaAndFunctionEventQueryGroupBy])
        indirect case formulaAndFunctionEventQueryGroupByFields(Datadog.FormulaAndFunctionEventQueryGroupByFields)
        case other(JSON)
    }
}

extension Datadog.FormulaAndFunctionEventQueryGroupByConfig {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["fields"]) { return .formulaAndFunctionEventQueryGroupByFields(try Datadog.FormulaAndFunctionEventQueryGroupByFields.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Datadog.FormulaAndFunctionEventQueryGroupBy.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Datadog.FormulaAndFunctionEventQueryGroupBy.coder).json(value)
                case .formulaAndFunctionEventQueryGroupByFields(let value): try Datadog.FormulaAndFunctionEventQueryGroupByFields.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
