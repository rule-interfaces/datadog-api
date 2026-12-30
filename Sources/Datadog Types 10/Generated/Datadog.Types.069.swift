public import Datadog_Types_1
public import Datadog_Types_2
public import JSON

extension Datadog {
    public enum DashboardDefaultTimeframeSetting: Hashable, Sendable, JSON.Coded {
        indirect case dashboardLiveTimeframe(Datadog.DashboardLiveTimeframe)
        indirect case dashboardFixedTimeframe(Datadog.DashboardFixedTimeframe)
        case other(JSON)
    }
}

extension Datadog.DashboardDefaultTimeframeSetting {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("live") { return .dashboardLiveTimeframe(try Datadog.DashboardLiveTimeframe.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("fixed") { return .dashboardFixedTimeframe(try Datadog.DashboardFixedTimeframe.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .dashboardLiveTimeframe(let value): try Datadog.DashboardLiveTimeframe.coder.json(value)
                case .dashboardFixedTimeframe(let value): try Datadog.DashboardFixedTimeframe.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
