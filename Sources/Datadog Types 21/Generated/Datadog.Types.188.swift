public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_19
public import JSON

extension Datadog {
    public enum ReportScheduleIncludedResource: Hashable, Sendable, JSON.Coded {
        indirect case reportScheduleAuthor(Datadog.ReportScheduleAuthor)
        indirect case reportScheduleResource(Datadog.ReportScheduleResource)
        case other(JSON)
    }
}

extension Datadog.ReportScheduleIncludedResource {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("users") { return .reportScheduleAuthor(try Datadog.ReportScheduleAuthor.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("resource") { return .reportScheduleResource(try Datadog.ReportScheduleResource.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .reportScheduleAuthor(let value): try Datadog.ReportScheduleAuthor.coder.json(value)
                case .reportScheduleResource(let value): try Datadog.ReportScheduleResource.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
