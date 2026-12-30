public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayRateLimitInstancesSummaryResource: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiGatewayRateLimitInstancesSummaryAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.AiGatewayRateLimitInstancesSummaryResource.TypeValue

        public init(attributes: Datadog.AiGatewayRateLimitInstancesSummaryAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .rateLimitInstancesSummary
        }

        private init(
            attributes: Datadog.AiGatewayRateLimitInstancesSummaryAttributes,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            type: Datadog.AiGatewayRateLimitInstancesSummaryResource.TypeValue
        ) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AiGatewayRateLimitInstancesSummaryResource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiGatewayRateLimitInstancesSummaryResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rateLimitInstancesSummary = "rate-limit-instances-summary"
    }
}
