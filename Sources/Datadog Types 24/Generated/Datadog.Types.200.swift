public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_15
public import Datadog_Types_20
public import Datadog_Types_22
public import Datadog_Types_23
public import JSON

extension Datadog {
    public enum EscalationPolicyIncluded: Hashable, Sendable, JSON.Coded {
        indirect case escalationPolicyStep(Datadog.EscalationPolicyStep)
        indirect case escalationPolicyUser(Datadog.EscalationPolicyUser)
        indirect case scheduleData(Datadog.ScheduleData)
        indirect case configuredSchedule(Datadog.ConfiguredSchedule)
        indirect case teamReference(Datadog.TeamReference)
        indirect case escalationPolicyAgent(Datadog.EscalationPolicyAgent)
        case other(JSON)
    }
}

extension Datadog.EscalationPolicyIncluded {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("schedule_target") { return .configuredSchedule(try Datadog.ConfiguredSchedule.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("agent") { return .escalationPolicyAgent(try Datadog.EscalationPolicyAgent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("steps") { return .escalationPolicyStep(try Datadog.EscalationPolicyStep.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("users") { return .escalationPolicyUser(try Datadog.EscalationPolicyUser.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("schedules") { return .scheduleData(try Datadog.ScheduleData.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("teams") { return .teamReference(try Datadog.TeamReference.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .escalationPolicyStep(let value): try Datadog.EscalationPolicyStep.coder.json(value)
                case .escalationPolicyUser(let value): try Datadog.EscalationPolicyUser.coder.json(value)
                case .scheduleData(let value): try Datadog.ScheduleData.coder.json(value)
                case .configuredSchedule(let value): try Datadog.ConfiguredSchedule.coder.json(value)
                case .teamReference(let value): try Datadog.TeamReference.coder.json(value)
                case .escalationPolicyAgent(let value): try Datadog.EscalationPolicyAgent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
