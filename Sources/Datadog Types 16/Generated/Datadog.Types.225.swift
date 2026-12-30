public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_2
public import JSON

extension Datadog {
    public enum DowntimeScheduleCreateRequest: Hashable, Sendable, JSON.Coded {
        indirect case downtimeScheduleRecurrencesCreateRequest(Datadog.DowntimeScheduleRecurrencesCreateRequest)
        indirect case downtimeScheduleOneTimeCreateUpdateRequest(Datadog.DowntimeScheduleOneTimeCreateUpdateRequest)
        case other(JSON)
    }
}

extension Datadog.DowntimeScheduleCreateRequest {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["recurrences"]) {
                    return .downtimeScheduleRecurrencesCreateRequest(try Datadog.DowntimeScheduleRecurrencesCreateRequest.coder.parse(json: json))
                }
                if json.isObject { return .downtimeScheduleOneTimeCreateUpdateRequest(try Datadog.DowntimeScheduleOneTimeCreateUpdateRequest.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .downtimeScheduleRecurrencesCreateRequest(let value): try Datadog.DowntimeScheduleRecurrencesCreateRequest.coder.json(value)
                case .downtimeScheduleOneTimeCreateUpdateRequest(let value): try Datadog.DowntimeScheduleOneTimeCreateUpdateRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
