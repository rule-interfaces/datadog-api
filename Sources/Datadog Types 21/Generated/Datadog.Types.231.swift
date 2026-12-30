public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Layer: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.Layer.TypeValue
        public var attributes: Datadog.LayerAttributes?
        public var id: String?
        public var relationships: Datadog.LayerRelationships?

        public init(attributes: Datadog.LayerAttributes? = nil, id: String? = nil, relationships: Datadog.LayerRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .layers
        }

        private init(type: Datadog.Layer.TypeValue, attributes: Datadog.LayerAttributes?, id: String?, relationships: Datadog.LayerRelationships?) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.Layer.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.Layer {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case layers
    }
}
