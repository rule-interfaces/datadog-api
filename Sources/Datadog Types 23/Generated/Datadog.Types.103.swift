public import Datadog_Types_1
public import Datadog_Types_20
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatasetReportScheduleListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.DatasetReportScheduleResponseData]
        public var included: [Datadog.ReportScheduleIncludedResource]?

        public init(data: [Datadog.DatasetReportScheduleResponseData], included: [Datadog.ReportScheduleIncludedResource]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
