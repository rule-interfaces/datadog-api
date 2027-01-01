public import Datadog_Types_1
public import Datadog_Types_2
public import JSON

extension Datadog {
    public enum DowntimeMonitorIdentifier: Hashable, Sendable, JSON.Coded {
        indirect case downtimeMonitorIdentifierId(Datadog.DowntimeMonitorIdentifierId)
        indirect case downtimeMonitorIdentifierTags(Datadog.DowntimeMonitorIdentifierTags)
        case other(JSON)
    }
}

extension Datadog.DowntimeMonitorIdentifier {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["monitor_id"]) { return .downtimeMonitorIdentifierId(try Datadog.DowntimeMonitorIdentifierId.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["monitor_tags"]) { return .downtimeMonitorIdentifierTags(try Datadog.DowntimeMonitorIdentifierTags.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .downtimeMonitorIdentifierId(let value): try Datadog.DowntimeMonitorIdentifierId.coder.json(value)
                case .downtimeMonitorIdentifierTags(let value): try Datadog.DowntimeMonitorIdentifierTags.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
