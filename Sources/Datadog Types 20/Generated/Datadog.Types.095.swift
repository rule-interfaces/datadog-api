public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayPolicyRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiGatewayPolicyRequestAttributes
        public let type: Datadog.AiGatewayPolicyRequestData.TypeValue

        public init(attributes: Datadog.AiGatewayPolicyRequestAttributes) {
            self.attributes = attributes
            self.type = .routingDocuments
        }

        private init(attributes: Datadog.AiGatewayPolicyRequestAttributes, type: Datadog.AiGatewayPolicyRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.AiGatewayPolicyRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiGatewayPolicyRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case routingDocuments = "routing-documents"
    }
}
