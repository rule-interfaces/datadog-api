public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerGroupCreate: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SensitiveDataScannerGroupAttributes
        public let type: Datadog.SensitiveDataScannerGroupCreate.TypeValue
        public var relationships: Datadog.SensitiveDataScannerGroupRelationships?

        public init(attributes: Datadog.SensitiveDataScannerGroupAttributes, relationships: Datadog.SensitiveDataScannerGroupRelationships? = nil) {
            self.attributes = attributes
            self.relationships = relationships
            self.type = .sensitiveDataScannerGroup
        }

        private init(attributes: Datadog.SensitiveDataScannerGroupAttributes, type: Datadog.SensitiveDataScannerGroupCreate.TypeValue, relationships: Datadog.SensitiveDataScannerGroupRelationships?) {
            self.attributes = attributes
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.SensitiveDataScannerGroupCreate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SensitiveDataScannerGroupCreate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sensitiveDataScannerGroup = "sensitive_data_scanner_group"
    }
}
