public import Datadog_Types_1
public import Datadog_Types_22
public import JSON

extension Datadog {
    public enum ScheduleOnCallRespondersIncluded: Hashable, Sendable, JSON.Coded {
        indirect case scheduleOnCallResponderData(Datadog.ScheduleOnCallResponderData)
        indirect case shiftData(Datadog.ShiftData)
        indirect case scheduleData(Datadog.ScheduleData)
        indirect case user(Datadog.User)
        case other(JSON)
    }
}

extension Datadog.ScheduleOnCallRespondersIncluded {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("schedule_oncall_responder") { return .scheduleOnCallResponderData(try Datadog.ScheduleOnCallResponderData.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("shifts") { return .shiftData(try Datadog.ShiftData.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("schedules") { return .scheduleData(try Datadog.ScheduleData.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("users") { return .user(try Datadog.User.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .scheduleOnCallResponderData(let value): try Datadog.ScheduleOnCallResponderData.coder.json(value)
                case .shiftData(let value): try Datadog.ShiftData.coder.json(value)
                case .scheduleData(let value): try Datadog.ScheduleData.coder.json(value)
                case .user(let value): try Datadog.User.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
