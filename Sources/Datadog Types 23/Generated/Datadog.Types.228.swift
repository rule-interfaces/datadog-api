public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_14
public import Datadog_Types_15
public import Datadog_Types_21
public import JSON

extension Datadog {
    public enum OnCallPagesIncluded: Hashable, Sendable, JSON.Coded {
        indirect case scheduleUser(Datadog.ScheduleUser)
        indirect case teamReference(Datadog.TeamReference)
        indirect case onCallPageScheduledAction(Datadog.OnCallPageScheduledAction)
        indirect case onCallPageLink(Datadog.OnCallPageLink)
        case other(JSON)
    }
}

extension Datadog.OnCallPagesIncluded {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("users") { return .scheduleUser(try Datadog.ScheduleUser.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("scheduled_actions") { return .onCallPageScheduledAction(try Datadog.OnCallPageScheduledAction.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("links") { return .onCallPageLink(try Datadog.OnCallPageLink.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("teams") { return .teamReference(try Datadog.TeamReference.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .scheduleUser(let value): try Datadog.ScheduleUser.coder.json(value)
                case .teamReference(let value): try Datadog.TeamReference.coder.json(value)
                case .onCallPageScheduledAction(let value): try Datadog.OnCallPageScheduledAction.coder.json(value)
                case .onCallPageLink(let value): try Datadog.OnCallPageLink.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
