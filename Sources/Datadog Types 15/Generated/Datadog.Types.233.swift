public import Datadog_Types_1
public import Datadog_Types_9
public import JSON

extension Datadog {
    public enum WidgetTime: Hashable, Sendable, JSON.Coded {
        indirect case widgetLegacyLiveSpan(Datadog.WidgetLegacyLiveSpan)
        indirect case widgetNewLiveSpan(Datadog.WidgetNewLiveSpan)
        indirect case widgetNewFixedSpan(Datadog.WidgetNewFixedSpan)
        case other(JSON)
    }
}

extension Datadog.WidgetTime {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("live") { return .widgetNewLiveSpan(try Datadog.WidgetNewLiveSpan.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("fixed") { return .widgetNewFixedSpan(try Datadog.WidgetNewFixedSpan.coder.parse(json: json)) }
                if json.isObject { return .widgetLegacyLiveSpan(try Datadog.WidgetLegacyLiveSpan.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .widgetLegacyLiveSpan(let value): try Datadog.WidgetLegacyLiveSpan.coder.json(value)
                case .widgetNewLiveSpan(let value): try Datadog.WidgetNewLiveSpan.coder.json(value)
                case .widgetNewFixedSpan(let value): try Datadog.WidgetNewFixedSpan.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
