public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_15
public import Datadog_Types_21
public import Datadog_Types_22
public import JSON

extension Datadog {
    public enum ScheduleDataIncludedItem: Hashable, Sendable, JSON.Coded {
        indirect case teamReference(Datadog.TeamReference)
        indirect case layer(Datadog.Layer)
        indirect case scheduleMember(Datadog.ScheduleMember)
        indirect case scheduleUser(Datadog.ScheduleUser)
        case other(JSON)
    }
}

extension Datadog.ScheduleDataIncludedItem {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("users") { return .scheduleUser(try Datadog.ScheduleUser.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("teams") { return .teamReference(try Datadog.TeamReference.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("layers") { return .layer(try Datadog.Layer.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("members") { return .scheduleMember(try Datadog.ScheduleMember.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .teamReference(let value): try Datadog.TeamReference.coder.json(value)
                case .layer(let value): try Datadog.Layer.coder.json(value)
                case .scheduleMember(let value): try Datadog.ScheduleMember.coder.json(value)
                case .scheduleUser(let value): try Datadog.ScheduleUser.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
