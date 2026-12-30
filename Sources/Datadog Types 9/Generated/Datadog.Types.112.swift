public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayRateLimitUsageResource: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiGatewayRateLimitUsageAttributes
        public var id: String
        public let type: Datadog.AiGatewayRateLimitUsageResource.TypeValue

        public init(attributes: Datadog.AiGatewayRateLimitUsageAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .rateLimitUsage
        }

        private init(attributes: Datadog.AiGatewayRateLimitUsageAttributes, id: String, type: Datadog.AiGatewayRateLimitUsageResource.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AiGatewayRateLimitUsageResource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiGatewayRateLimitUsageResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rateLimitUsage = "rate-limit-usage"
    }
}
