public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_2
public import JSON

extension Datadog {
    public enum DowntimeScheduleResponse: Hashable, Sendable, JSON.Coded {
        indirect case downtimeScheduleRecurrencesResponse(Datadog.DowntimeScheduleRecurrencesResponse)
        indirect case downtimeScheduleOneTimeResponse(Datadog.DowntimeScheduleOneTimeResponse)
        case other(JSON)
    }
}

extension Datadog.DowntimeScheduleResponse {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["recurrences"]) { return .downtimeScheduleRecurrencesResponse(try Datadog.DowntimeScheduleRecurrencesResponse.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["start"]) { return .downtimeScheduleOneTimeResponse(try Datadog.DowntimeScheduleOneTimeResponse.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .downtimeScheduleRecurrencesResponse(let value): try Datadog.DowntimeScheduleRecurrencesResponse.coder.json(value)
                case .downtimeScheduleOneTimeResponse(let value): try Datadog.DowntimeScheduleOneTimeResponse.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
