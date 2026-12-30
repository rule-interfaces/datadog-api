public import Datadog_Types_1
public import Datadog_Types_19
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringDatasetVersionEntry: Hashable, Sendable, JSON.Coded {
        public var changes: [Datadog.SecurityMonitoringDatasetVersionFieldChange]
        public var dataset: Datadog.SecurityMonitoringDatasetAttributesResponse

        public init(changes: [Datadog.SecurityMonitoringDatasetVersionFieldChange], dataset: Datadog.SecurityMonitoringDatasetAttributesResponse) {
            self.changes = changes
            self.dataset = dataset
        }
    }
}
