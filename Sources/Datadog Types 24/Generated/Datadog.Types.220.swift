public import Datadog_Types_1
public import Datadog_Types_22
public import JSON

extension Datadog {
    public enum UserTeamIncluded: Hashable, Sendable, JSON.Coded {
        indirect case user(Datadog.User)
        indirect case team(Datadog.Team)
        case other(JSON)
    }
}

extension Datadog.UserTeamIncluded {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("team") { return .team(try Datadog.Team.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("users") { return .user(try Datadog.User.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .user(let value): try Datadog.User.coder.json(value)
                case .team(let value): try Datadog.Team.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
