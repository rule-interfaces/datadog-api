public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_21
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportScheduleListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ReportScheduleListResponseData]
        public var included: [Datadog.ReportScheduleIncludedResource]?
        public var links: Datadog.ReportScheduleListResponseLinks?
        public var meta: Datadog.ReportScheduleListResponseMeta?

        public init(
            data: [Datadog.ReportScheduleListResponseData],
            included: [Datadog.ReportScheduleIncludedResource]? = nil,
            links: Datadog.ReportScheduleListResponseLinks? = nil,
            meta: Datadog.ReportScheduleListResponseMeta? = nil
        ) {
            self.data = data
            self.included = included
            self.links = links
            self.meta = meta
        }
    }
}
