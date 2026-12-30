public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_2
public import JSON

extension Datadog {
    public enum DowntimeScheduleUpdateRequest: Hashable, Sendable, JSON.Coded {
        indirect case downtimeScheduleRecurrencesUpdateRequest(Datadog.DowntimeScheduleRecurrencesUpdateRequest)
        indirect case downtimeScheduleOneTimeCreateUpdateRequest(Datadog.DowntimeScheduleOneTimeCreateUpdateRequest)
        case other(JSON)
    }
}

extension Datadog.DowntimeScheduleUpdateRequest {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .downtimeScheduleRecurrencesUpdateRequest(try Datadog.DowntimeScheduleRecurrencesUpdateRequest.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .downtimeScheduleOneTimeCreateUpdateRequest(try Datadog.DowntimeScheduleOneTimeCreateUpdateRequest.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .downtimeScheduleRecurrencesUpdateRequest(let value): try Datadog.DowntimeScheduleRecurrencesUpdateRequest.coder.json(value)
                case .downtimeScheduleOneTimeCreateUpdateRequest(let value): try Datadog.DowntimeScheduleOneTimeCreateUpdateRequest.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
