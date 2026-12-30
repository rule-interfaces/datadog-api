public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayRateLimitWindowLimit: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var metric: Datadog.AiGatewayRateLimitWindowLimit.Metric
        public var window: Datadog.AiGatewayRateLimitWindowLimit.Window

        public init(amount: Int64, metric: Datadog.AiGatewayRateLimitWindowLimit.Metric, window: Datadog.AiGatewayRateLimitWindowLimit.Window) {
            self.amount = amount
            self.metric = metric
            self.window = window
        }
    }
}

extension Datadog.AiGatewayRateLimitWindowLimit.Metric {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "requests": .requests
            case "input_tokens": .inputTokens
            case "output_tokens": .outputTokens
            case "cost": .cost
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .requests: "requests"
        case .inputTokens: "input_tokens"
        case .outputTokens: "output_tokens"
        case .cost: "cost"
        case .other(let value): value
        }
    }
}

extension Datadog.AiGatewayRateLimitWindowLimit.Window {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "5m": ._5M
            case "15m": ._15M
            case "30m": ._30M
            case "1h": ._1H
            case "3h": ._3H
            case "6h": ._6H
            case "12h": ._12H
            case "24h": ._24H
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._5M: "5m"
        case ._15M: "15m"
        case ._30M: "30m"
        case ._1H: "1h"
        case ._3H: "3h"
        case ._6H: "6h"
        case ._12H: "12h"
        case ._24H: "24h"
        case .other(let value): value
        }
    }
}

extension Datadog.AiGatewayRateLimitWindowLimit {
    public enum Metric: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case requests
        case inputTokens
        case outputTokens
        case cost
        case other(String)
    }
}

extension Datadog.AiGatewayRateLimitWindowLimit {
    public enum Window: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _5M
        case _15M
        case _30M
        case _1H
        case _3H
        case _6H
        case _12H
        case _24H
        case other(String)
    }
}
