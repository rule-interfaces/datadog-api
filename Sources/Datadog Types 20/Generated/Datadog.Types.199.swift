public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayProviderResource: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiGatewayProviderAttributes
        public var id: String
        public let type: Datadog.AiGatewayProviderResource.TypeValue
        public var relationships: Datadog.AiGatewayProviderRelationships?

        public init(attributes: Datadog.AiGatewayProviderAttributes, id: String, relationships: Datadog.AiGatewayProviderRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .providers
        }

        private init(attributes: Datadog.AiGatewayProviderAttributes, id: String, type: Datadog.AiGatewayProviderResource.TypeValue, relationships: Datadog.AiGatewayProviderRelationships?) {
            self.attributes = attributes
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.AiGatewayProviderResource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiGatewayProviderResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case providers
    }
}
