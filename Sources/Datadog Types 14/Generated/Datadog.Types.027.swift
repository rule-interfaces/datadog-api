public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringDatasetDependenciesRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringDatasetDependenciesRequestAttributes

        public init(attributes: Datadog.SecurityMonitoringDatasetDependenciesRequestAttributes) {
            self.attributes = attributes
        }
    }
}
