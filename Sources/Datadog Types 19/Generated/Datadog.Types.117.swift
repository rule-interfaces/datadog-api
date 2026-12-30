public import Datadog_Types_1
public import Datadog_Types_14
public import JSON

extension Datadog {
    public enum SharedDashboardIncluded: Hashable, Sendable, JSON.Coded {
        indirect case sharedDashboardIncludedDashboard(Datadog.SharedDashboardIncludedDashboard)
        indirect case sharedDashboardIncludedUser(Datadog.SharedDashboardIncludedUser)
        case other(JSON)
    }
}

extension Datadog.SharedDashboardIncluded {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("dashboard") { return .sharedDashboardIncludedDashboard(try Datadog.SharedDashboardIncludedDashboard.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("user") { return .sharedDashboardIncludedUser(try Datadog.SharedDashboardIncludedUser.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .sharedDashboardIncludedDashboard(let value): try Datadog.SharedDashboardIncludedDashboard.coder.json(value)
                case .sharedDashboardIncludedUser(let value): try Datadog.SharedDashboardIncludedUser.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
