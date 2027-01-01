public import Datadog_Types_1
public import Datadog_Types_2
public import Datadog_Types_7
public import Datadog_Types_8
public import Datadog_Types_9
public import JSON

extension Datadog {
    public enum EscalationTarget: Hashable, Sendable, JSON.Coded {
        indirect case teamTarget(Datadog.TeamTarget)
        indirect case userTarget(Datadog.UserTarget)
        indirect case scheduleTarget(Datadog.ScheduleTarget)
        indirect case configuredScheduleTarget(Datadog.ConfiguredScheduleTarget)
        indirect case agentTarget(Datadog.AgentTarget)
        case other(JSON)
    }
}

extension Datadog.EscalationTarget {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("teams") { return .teamTarget(try Datadog.TeamTarget.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("users") { return .userTarget(try Datadog.UserTarget.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("schedules") { return .scheduleTarget(try Datadog.ScheduleTarget.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("schedule_target") { return .configuredScheduleTarget(try Datadog.ConfiguredScheduleTarget.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("agent") { return .agentTarget(try Datadog.AgentTarget.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .teamTarget(let value): try Datadog.TeamTarget.coder.json(value)
                case .userTarget(let value): try Datadog.UserTarget.coder.json(value)
                case .scheduleTarget(let value): try Datadog.ScheduleTarget.coder.json(value)
                case .configuredScheduleTarget(let value): try Datadog.ConfiguredScheduleTarget.coder.json(value)
                case .agentTarget(let value): try Datadog.AgentTarget.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
