public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringDatasetUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringDatasetAttributesRequest
        public let type: Datadog.SecurityMonitoringDatasetUpdateData.TypeValue

        public init(attributes: Datadog.SecurityMonitoringDatasetAttributesRequest) {
            self.attributes = attributes
            self.type = .datasetUpdate
        }

        private init(attributes: Datadog.SecurityMonitoringDatasetAttributesRequest, type: Datadog.SecurityMonitoringDatasetUpdateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringDatasetUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringDatasetUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case datasetUpdate
    }
}
