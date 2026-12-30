public import Coder
public import Datadog_Types_1
public import Datadog_Types_9
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayRateLimitResource: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiGatewayRateLimitAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.AiGatewayRateLimitResource.TypeValue

        public init(attributes: Datadog.AiGatewayRateLimitAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .rateLimits
        }

        private init(attributes: Datadog.AiGatewayRateLimitAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.AiGatewayRateLimitResource.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AiGatewayRateLimitResource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiGatewayRateLimitResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rateLimits = "rate-limits"
    }
}
