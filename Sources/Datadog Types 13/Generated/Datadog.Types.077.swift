public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportScheduleListResponseMeta: Hashable, Sendable, JSON.Coded {
        public var pagination: Datadog.ReportScheduleListResponsePagination?

        public init(pagination: Datadog.ReportScheduleListResponsePagination? = nil) {
            self.pagination = pagination
        }
    }
}
