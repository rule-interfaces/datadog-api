public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostTagKeyMetadata: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CostTagKeyMetadataAttributes
        public var id: String
        public let type: Datadog.CostTagKeyMetadata.TypeValue

        public init(attributes: Datadog.CostTagKeyMetadataAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .costTagKeyMetadata
        }

        private init(attributes: Datadog.CostTagKeyMetadataAttributes, id: String, type: Datadog.CostTagKeyMetadata.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.CostTagKeyMetadata.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CostTagKeyMetadata {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case costTagKeyMetadata = "cost_tag_key_metadata"
    }
}
