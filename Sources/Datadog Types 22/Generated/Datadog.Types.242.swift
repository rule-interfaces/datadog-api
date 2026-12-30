import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerGroupIncludedItem: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.SensitiveDataScannerGroupIncludedItem.TypeValue.sensitiveDataScannerGroup)
        public let type: Datadog.SensitiveDataScannerGroupIncludedItem.TypeValue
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
            type: Datadog.SensitiveDataScannerGroupIncludedItem.TypeValue,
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

extension Datadog.SensitiveDataScannerGroupIncludedItem.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SensitiveDataScannerGroupIncludedItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sensitiveDataScannerGroup = "sensitive_data_scanner_group"
    }
}
