import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerGroupUpdate: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.SensitiveDataScannerGroupUpdate.TypeValue.sensitiveDataScannerGroup)
        public let type: Datadog.SensitiveDataScannerGroupUpdate.TypeValue
        public var attributes: Datadog.SensitiveDataScannerGroupAttributes?
        public var id: String?
        public var relationships: Datadog.SensitiveDataScannerGroupRelationships?

        public init(attributes: Datadog.SensitiveDataScannerGroupAttributes? = nil, id: String? = nil, relationships: Datadog.SensitiveDataScannerGroupRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .sensitiveDataScannerGroup
        }

        private init(
            type: Datadog.SensitiveDataScannerGroupUpdate.TypeValue,
            attributes: Datadog.SensitiveDataScannerGroupAttributes?,
            id: String?,
            relationships: Datadog.SensitiveDataScannerGroupRelationships?
        ) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.SensitiveDataScannerGroupUpdate.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SensitiveDataScannerGroupUpdate {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sensitiveDataScannerGroup = "sensitive_data_scanner_group"
    }
}
