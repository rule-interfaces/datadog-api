public import Coder
public import Datadog_Types_1
public import Datadog_Types_9
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayRateLimitUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiGatewayRateLimitUpdateAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.AiGatewayRateLimitUpdateData.TypeValue

        public init(attributes: Datadog.AiGatewayRateLimitUpdateAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .rateLimits
        }

        private init(attributes: Datadog.AiGatewayRateLimitUpdateAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.AiGatewayRateLimitUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AiGatewayRateLimitUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiGatewayRateLimitUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rateLimits = "rate-limits"
    }
}
