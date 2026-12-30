public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayRateLimitInstanceResource: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiGatewayRateLimitInstanceAttributes
        public var id: String
        public let type: Datadog.AiGatewayRateLimitInstanceResource.TypeValue

        public init(attributes: Datadog.AiGatewayRateLimitInstanceAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .rateLimitInstances
        }

        private init(attributes: Datadog.AiGatewayRateLimitInstanceAttributes, id: String, type: Datadog.AiGatewayRateLimitInstanceResource.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AiGatewayRateLimitInstanceResource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiGatewayRateLimitInstanceResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rateLimitInstances = "rate-limit-instances"
    }
}
