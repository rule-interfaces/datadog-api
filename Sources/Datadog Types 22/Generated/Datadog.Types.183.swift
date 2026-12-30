public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringDatasetData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityMonitoringDatasetAttributesResponse
        public var id: String
        public let type: Datadog.SecurityMonitoringDatasetData.TypeValue

        public init(attributes: Datadog.SecurityMonitoringDatasetAttributesResponse, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .dataset
        }

        private init(attributes: Datadog.SecurityMonitoringDatasetAttributesResponse, id: String, type: Datadog.SecurityMonitoringDatasetData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SecurityMonitoringDatasetData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityMonitoringDatasetData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dataset
    }
}
