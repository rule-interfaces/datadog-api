public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayRateLimitUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var costMicrocentsPerMinute: Int64?
        public var enabled: Bool?
        public var inputTokensPerMinute: Int64?
        public var mode: Datadog.AiGatewayRateLimitUpdateAttributes.Mode?
        public var name: String?
        public var outputTokensPerMinute: Int64?
        public var requestsPerMinute: Int64?
        public var tags: [String: String]?
        public var teamId: String?
        public var userId: String?
        public var windowLimits: [Datadog.AiGatewayRateLimitWindowLimit]?

        public init(
            costMicrocentsPerMinute: Int64? = nil,
            enabled: Bool? = nil,
            inputTokensPerMinute: Int64? = nil,
            mode: Datadog.AiGatewayRateLimitUpdateAttributes.Mode? = nil,
            name: String? = nil,
            outputTokensPerMinute: Int64? = nil,
            requestsPerMinute: Int64? = nil,
            tags: [String: String]? = nil,
            teamId: String? = nil,
            userId: String? = nil,
            windowLimits: [Datadog.AiGatewayRateLimitWindowLimit]? = nil
        ) {
            self.costMicrocentsPerMinute = costMicrocentsPerMinute
            self.enabled = enabled
            self.inputTokensPerMinute = inputTokensPerMinute
            self.mode = mode
            self.name = name
            self.outputTokensPerMinute = outputTokensPerMinute
            self.requestsPerMinute = requestsPerMinute
            self.tags = tags
            self.teamId = teamId
            self.userId = userId
            self.windowLimits = windowLimits
        }
    }
}

extension Datadog.AiGatewayRateLimitUpdateAttributes.Mode {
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

extension Datadog.AiGatewayRateLimitUpdateAttributes {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alert
        case enforce
        case other(String)
    }
}
