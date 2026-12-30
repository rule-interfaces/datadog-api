public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScannedAssetMetadata: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ScannedAssetMetadataAttributes
        public var id: String
        public let type: Datadog.ScannedAssetMetadata.TypeValue

        public init(attributes: Datadog.ScannedAssetMetadataAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .scannedAssetsMetadata
        }

        private init(attributes: Datadog.ScannedAssetMetadataAttributes, id: String, type: Datadog.ScannedAssetMetadata.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ScannedAssetMetadata.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ScannedAssetMetadata {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scannedAssetsMetadata = "scanned-assets-metadata"
    }
}
