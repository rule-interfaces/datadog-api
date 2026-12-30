public import Datadog_Types_1
public import JSON

extension Datadog {
    public enum BarChartWidgetDisplay: Hashable, Sendable, JSON.Coded {
        indirect case barChartWidgetStacked(Datadog.BarChartWidgetStacked)
        indirect case barChartWidgetFlat(Datadog.BarChartWidgetFlat)
        case other(JSON)
    }
}

extension Datadog.BarChartWidgetDisplay {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("stacked") { return .barChartWidgetStacked(try Datadog.BarChartWidgetStacked.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("flat") { return .barChartWidgetFlat(try Datadog.BarChartWidgetFlat.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .barChartWidgetStacked(let value): try Datadog.BarChartWidgetStacked.coder.json(value)
                case .barChartWidgetFlat(let value): try Datadog.BarChartWidgetFlat.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
