public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllocationExposureScheduleResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AllocationExposureScheduleData

        public init(data: Datadog.AllocationExposureScheduleData) {
            self.data = data
        }
    }
}
