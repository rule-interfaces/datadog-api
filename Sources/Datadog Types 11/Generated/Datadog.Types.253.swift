public import Datadog_Types_1
public import Datadog_Types_3
public import JSON

extension Datadog {
    public enum HeatgridSortBy: Hashable, Sendable, JSON.Coded {
        indirect case heatgridSortByValue(Datadog.HeatgridSortByValue)
        indirect case heatgridSortByLabel(Datadog.HeatgridSortByLabel)
        case other(JSON)
    }
}

extension Datadog.HeatgridSortBy {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["property"] == .string("value") { return .heatgridSortByValue(try Datadog.HeatgridSortByValue.coder.parse(json: json)) }
                if json.isObject && json["property"] == .string("label") { return .heatgridSortByLabel(try Datadog.HeatgridSortByLabel.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .heatgridSortByValue(let value): try Datadog.HeatgridSortByValue.coder.json(value)
                case .heatgridSortByLabel(let value): try Datadog.HeatgridSortByLabel.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
