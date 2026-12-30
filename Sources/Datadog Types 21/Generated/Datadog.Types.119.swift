public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviewEntityResponseData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.PreviewEntityResponseData.TypeValue
        public var attributes: Datadog.EntityResponseDataAttributes?
        public var id: String?
        public var relationships: Datadog.EntityResponseDataRelationships?

        public init(attributes: Datadog.EntityResponseDataAttributes? = nil, id: String? = nil, relationships: Datadog.EntityResponseDataRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .entity
        }

        private init(type: Datadog.PreviewEntityResponseData.TypeValue, attributes: Datadog.EntityResponseDataAttributes?, id: String?, relationships: Datadog.EntityResponseDataRelationships?) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.PreviewEntityResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.PreviewEntityResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case entity
    }
}
