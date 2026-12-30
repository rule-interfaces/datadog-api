public import Datadog_Types_1
public import Datadog_Types_20
public import Datadog_Types_22
public import JSON

extension Datadog {
    public enum TeamOnCallRespondersIncluded: Hashable, Sendable, JSON.Coded {
        indirect case user(Datadog.User)
        indirect case escalation(Datadog.Escalation)
        case other(JSON)
    }
}

extension Datadog.TeamOnCallRespondersIncluded {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("escalation_policy_steps") { return .escalation(try Datadog.Escalation.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("users") { return .user(try Datadog.User.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .user(let value): try Datadog.User.coder.json(value)
                case .escalation(let value): try Datadog.Escalation.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
