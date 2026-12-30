public import Datadog_Types_1
public import Datadog_Types_8
public import JSON

extension Datadog {
    public enum ToplistWidgetDisplay: Hashable, Sendable, JSON.Coded {
        indirect case toplistWidgetStacked(Datadog.ToplistWidgetStacked)
        indirect case toplistWidgetFlat(Datadog.ToplistWidgetFlat)
        case other(JSON)
    }
}

extension Datadog.ToplistWidgetDisplay {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("stacked") { return .toplistWidgetStacked(try Datadog.ToplistWidgetStacked.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("flat") { return .toplistWidgetFlat(try Datadog.ToplistWidgetFlat.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .toplistWidgetStacked(let value): try Datadog.ToplistWidgetStacked.coder.json(value)
                case .toplistWidgetFlat(let value): try Datadog.ToplistWidgetFlat.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
