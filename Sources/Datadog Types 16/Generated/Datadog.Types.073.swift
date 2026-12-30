public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayRateLimitCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiGatewayRateLimitCreateAttributes
        public let type: Datadog.AiGatewayRateLimitCreateData.TypeValue

        public init(attributes: Datadog.AiGatewayRateLimitCreateAttributes) {
            self.attributes = attributes
            self.type = .rateLimits
        }

        private init(attributes: Datadog.AiGatewayRateLimitCreateAttributes, type: Datadog.AiGatewayRateLimitCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.AiGatewayRateLimitCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiGatewayRateLimitCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rateLimits = "rate-limits"
    }
}
