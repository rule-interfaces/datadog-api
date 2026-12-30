public import Datadog_Types_1
public import Datadog_Types_9
public import JSON

extension Datadog {
    public enum WidgetSortOrderBy: Hashable, Sendable, JSON.Coded {
        indirect case widgetFormulaSort(Datadog.WidgetFormulaSort)
        indirect case widgetGroupSort(Datadog.WidgetGroupSort)
        case other(JSON)
    }
}

extension Datadog.WidgetSortOrderBy {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("formula") { return .widgetFormulaSort(try Datadog.WidgetFormulaSort.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("group") { return .widgetGroupSort(try Datadog.WidgetGroupSort.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .widgetFormulaSort(let value): try Datadog.WidgetFormulaSort.coder.json(value)
                case .widgetGroupSort(let value): try Datadog.WidgetGroupSort.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
