import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerReorderConfig: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.SensitiveDataScannerReorderConfig.TypeValue.sensitiveDataScannerConfiguration)
        public let type: Datadog.SensitiveDataScannerReorderConfig.TypeValue
        public var id: String?
        public var relationships: Datadog.SensitiveDataScannerConfigurationRelationships?

        public init(id: String? = nil, relationships: Datadog.SensitiveDataScannerConfigurationRelationships? = nil) {
            self.id = id
            self.relationships = relationships
            self.type = .sensitiveDataScannerConfiguration
        }

        private init(type: Datadog.SensitiveDataScannerReorderConfig.TypeValue, id: String?, relationships: Datadog.SensitiveDataScannerConfigurationRelationships?) {
            self.type = type
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.SensitiveDataScannerReorderConfig.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SensitiveDataScannerReorderConfig {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sensitiveDataScannerConfiguration = "sensitive_data_scanner_configuration"
    }
}
