public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayPolicyResource: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiGatewayPolicyAttributes
        public var id: String
        public let type: Datadog.AiGatewayPolicyResource.TypeValue

        public init(attributes: Datadog.AiGatewayPolicyAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .routingDocuments
        }

        private init(attributes: Datadog.AiGatewayPolicyAttributes, id: String, type: Datadog.AiGatewayPolicyResource.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AiGatewayPolicyResource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiGatewayPolicyResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case routingDocuments = "routing-documents"
    }
}
