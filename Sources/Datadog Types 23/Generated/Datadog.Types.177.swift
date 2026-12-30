public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_22
public import JSON

extension Datadog {
    public enum DowntimeResponseIncludedItem: Hashable, Sendable, JSON.Coded {
        indirect case user(Datadog.User)
        indirect case downtimeMonitorIncludedItem(Datadog.DowntimeMonitorIncludedItem)
        case other(JSON)
    }
}

extension Datadog.DowntimeResponseIncludedItem {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("users") { return .user(try Datadog.User.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("monitors") { return .downtimeMonitorIncludedItem(try Datadog.DowntimeMonitorIncludedItem.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .user(let value): try Datadog.User.coder.json(value)
                case .downtimeMonitorIncludedItem(let value): try Datadog.DowntimeMonitorIncludedItem.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
