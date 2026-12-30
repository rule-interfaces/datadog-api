public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayDiscoveredModelResource: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiGatewayDiscoveredModelAttributes
        public var id: String
        public let type: Datadog.AiGatewayDiscoveredModelResource.TypeValue

        public init(attributes: Datadog.AiGatewayDiscoveredModelAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .providerModels
        }

        private init(attributes: Datadog.AiGatewayDiscoveredModelAttributes, id: String, type: Datadog.AiGatewayDiscoveredModelResource.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AiGatewayDiscoveredModelResource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiGatewayDiscoveredModelResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case providerModels = "provider-models"
    }
}
