public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SensitiveDataScannerTargetGroupData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SensitiveDataScannerTargetGroupAttributes
        public var id: String
        public var relationships: Datadog.SensitiveDataScannerTargetGroupRelationships
        public let type: Datadog.SensitiveDataScannerTargetGroupData.TypeValue

        public init(attributes: Datadog.SensitiveDataScannerTargetGroupAttributes, id: String, relationships: Datadog.SensitiveDataScannerTargetGroupRelationships) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .sensitiveDataScannerGroup
        }

        private init(
            attributes: Datadog.SensitiveDataScannerTargetGroupAttributes,
            id: String,
            relationships: Datadog.SensitiveDataScannerTargetGroupRelationships,
            type: Datadog.SensitiveDataScannerTargetGroupData.TypeValue
        ) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = type
        }
    }
}

extension Datadog.SensitiveDataScannerTargetGroupData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SensitiveDataScannerTargetGroupData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sensitiveDataScannerGroup = "sensitive_data_scanner_group"
    }
}
