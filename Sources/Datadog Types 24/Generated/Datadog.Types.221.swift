public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_22
public import JSON

extension Datadog {
    public enum TeamIncluded: Hashable, Sendable, JSON.Coded {
        indirect case user(Datadog.User)
        indirect case teamLink(Datadog.TeamLink)
        indirect case userTeamPermission(Datadog.UserTeamPermission)
        case other(JSON)
    }
}

extension Datadog.TeamIncluded {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("team_links") { return .teamLink(try Datadog.TeamLink.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("user_team_permissions") { return .userTeamPermission(try Datadog.UserTeamPermission.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("users") { return .user(try Datadog.User.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .user(let value): try Datadog.User.coder.json(value)
                case .teamLink(let value): try Datadog.TeamLink.coder.json(value)
                case .userTeamPermission(let value): try Datadog.UserTeamPermission.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
