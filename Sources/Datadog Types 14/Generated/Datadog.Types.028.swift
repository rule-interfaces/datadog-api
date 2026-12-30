public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringDatasetCreateResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringDatasetCreateResponseData

        public init(data: Datadog.SecurityMonitoringDatasetCreateResponseData) {
            self.data = data
        }
    }
}
