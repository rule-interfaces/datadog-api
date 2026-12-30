public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringDatasetCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringDatasetAttributesRequest
        public let type: Datadog.SecurityMonitoringDatasetCreateData.TypeValue

        public init(attributes: Datadog.SecurityMonitoringDatasetAttributesRequest) {
            self.attributes = attributes
            self.type = .datasetCreate
        }

        private init(attributes: Datadog.SecurityMonitoringDatasetAttributesRequest, type: Datadog.SecurityMonitoringDatasetCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringDatasetCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringDatasetCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case datasetCreate
    }
}
