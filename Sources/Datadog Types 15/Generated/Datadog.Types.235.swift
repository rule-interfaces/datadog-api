public import Datadog_Types_1
public import Datadog_Types_8
public import JSON

extension Datadog {
    public enum SunburstWidgetLegend: Hashable, Sendable, JSON.Coded {
        indirect case sunburstWidgetLegendTable(Datadog.SunburstWidgetLegendTable)
        indirect case sunburstWidgetLegendInlineAutomatic(Datadog.SunburstWidgetLegendInlineAutomatic)
        case other(JSON)
    }
}

extension Datadog.SunburstWidgetLegend {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && (json["type"] == .string("table") || json["type"] == .string("none")) {
                    return .sunburstWidgetLegendTable(try Datadog.SunburstWidgetLegendTable.coder.parse(json: json))
                }
                if json.isObject && (json["type"] == .string("inline") || json["type"] == .string("automatic")) {
                    return .sunburstWidgetLegendInlineAutomatic(try Datadog.SunburstWidgetLegendInlineAutomatic.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .sunburstWidgetLegendTable(let value): try Datadog.SunburstWidgetLegendTable.coder.json(value)
                case .sunburstWidgetLegendInlineAutomatic(let value): try Datadog.SunburstWidgetLegendInlineAutomatic.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
