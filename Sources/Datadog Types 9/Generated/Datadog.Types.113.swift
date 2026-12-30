public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayRateLimitCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var costMicrocentsPerMinute: Int64?
        public var inputTokensPerMinute: Int64?
        public var mode: Datadog.AiGatewayRateLimitCreateAttributes.Mode?
        public var outputTokensPerMinute: Int64?
        public var requestsPerMinute: Int64?
        public var selector: [Datadog.AiGatewayRateLimitSelectorEntry]?
        public var tags: [String: String]?
        public var teamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var windowLimits: [Datadog.AiGatewayRateLimitWindowLimit]?

        public init(
            name: String,
            costMicrocentsPerMinute: Int64? = nil,
            inputTokensPerMinute: Int64? = nil,
            mode: Datadog.AiGatewayRateLimitCreateAttributes.Mode? = nil,
            outputTokensPerMinute: Int64? = nil,
            requestsPerMinute: Int64? = nil,
            selector: [Datadog.AiGatewayRateLimitSelectorEntry]? = nil,
            tags: [String: String]? = nil,
            teamId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            windowLimits: [Datadog.AiGatewayRateLimitWindowLimit]? = nil
        ) {
            self.name = name
            self.costMicrocentsPerMinute = costMicrocentsPerMinute
            self.inputTokensPerMinute = inputTokensPerMinute
            self.mode = mode
            self.outputTokensPerMinute = outputTokensPerMinute
            self.requestsPerMinute = requestsPerMinute
            self.selector = selector
            self.tags = tags
            self.teamId = teamId
            self.userId = userId
            self.windowLimits = windowLimits
        }
    }
}

extension Datadog.AiGatewayRateLimitCreateAttributes.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALERT": .alert
            case "ENFORCE": .enforce
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .alert: "ALERT"
        case .enforce: "ENFORCE"
        case .other(let value): value
        }
    }
}

extension Datadog.AiGatewayRateLimitCreateAttributes {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alert
        case enforce
        case other(String)
    }
}
