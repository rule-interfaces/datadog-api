public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringDatasetDependentsData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringDatasetDependentsAttributes
        public var id: String
        public let type: Datadog.SecurityMonitoringDatasetDependentsData.TypeValue

        public init(attributes: Datadog.SecurityMonitoringDatasetDependentsAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .datasetDependents
        }

        private init(attributes: Datadog.SecurityMonitoringDatasetDependentsAttributes, id: String, type: Datadog.SecurityMonitoringDatasetDependentsData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringDatasetDependentsData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringDatasetDependentsData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case datasetDependents
    }
}
