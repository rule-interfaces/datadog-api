import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerGetConfigResponseData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.SensitiveDataScannerGetConfigResponseData.TypeValue.sensitiveDataScannerConfiguration)
        public let type: Datadog.SensitiveDataScannerGetConfigResponseData.TypeValue
        public var attributes: JSON?
        public var id: String?
        public var relationships: Datadog.SensitiveDataScannerConfigurationRelationships?

        public init(attributes: JSON? = nil, id: String? = nil, relationships: Datadog.SensitiveDataScannerConfigurationRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .sensitiveDataScannerConfiguration
        }

        private init(type: Datadog.SensitiveDataScannerGetConfigResponseData.TypeValue, attributes: JSON?, id: String?, relationships: Datadog.SensitiveDataScannerConfigurationRelationships?) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.SensitiveDataScannerGetConfigResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SensitiveDataScannerGetConfigResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sensitiveDataScannerConfiguration = "sensitive_data_scanner_configuration"
    }
}
