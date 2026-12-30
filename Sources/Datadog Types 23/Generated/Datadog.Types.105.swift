public import Datadog_Types_1
public import Datadog_Types_21
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportScheduleResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ReportScheduleResponseData
        public var included: [Datadog.ReportScheduleIncludedResource]?

        public init(data: Datadog.ReportScheduleResponseData, included: [Datadog.ReportScheduleIncludedResource]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
