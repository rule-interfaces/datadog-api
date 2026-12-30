public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringDatasetDependenciesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SecurityMonitoringDatasetDependentsData]

        public init(data: [Datadog.SecurityMonitoringDatasetDependentsData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleBulkDeleteResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringRuleBulkDeleteResponseData?

        public init(data: Datadog.SecurityMonitoringRuleBulkDeleteResponseData? = nil) {
            self.data = data
        }
    }
}
