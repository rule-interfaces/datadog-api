public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringDatasetVersionHistoryData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringDatasetVersionHistoryAttributes
        public var id: String
        public let type: Datadog.SecurityMonitoringDatasetVersionHistoryData.TypeValue

        public init(attributes: Datadog.SecurityMonitoringDatasetVersionHistoryAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .datasetVersionHistory
        }

        private init(attributes: Datadog.SecurityMonitoringDatasetVersionHistoryAttributes, id: String, type: Datadog.SecurityMonitoringDatasetVersionHistoryData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringDatasetVersionHistoryData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringDatasetVersionHistoryData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case datasetVersionHistory = "dataset_version_history"
    }
}
