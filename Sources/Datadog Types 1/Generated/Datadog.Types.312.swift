public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayRoutingRuleTarget: Hashable, Sendable, JSON.Coded {
        public var type: Datadog.AiGatewayRoutingRuleTarget.TypeValue
        public var `default`: Bool?
        public var id: Int64?
        public var model: String?
        public var modelId: Int64?
        public var provider: String?
        public var reasoningLevel: Datadog.AiGatewayRoutingRuleTarget.ReasoningLevel?
        public var rubric: String?
        public var slug: String?
        public var weight: Int64?

        public init(
            type: Datadog.AiGatewayRoutingRuleTarget.TypeValue,
            default: Bool? = nil,
            id: Int64? = nil,
            model: String? = nil,
            modelId: Int64? = nil,
            provider: String? = nil,
            reasoningLevel: Datadog.AiGatewayRoutingRuleTarget.ReasoningLevel? = nil,
            rubric: String? = nil,
            slug: String? = nil,
            weight: Int64? = nil
        ) {
            self.type = type
            self.`default` = `default`
            self.id = id
            self.model = model
            self.modelId = modelId
            self.provider = provider
            self.reasoningLevel = reasoningLevel
            self.rubric = rubric
            self.slug = slug
            self.weight = weight
        }
    }
}

extension Datadog.AiGatewayRoutingRuleTarget.ReasoningLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "minimal": .minimal
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "xhigh": .xhigh
            case "max": .max
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .minimal: "minimal"
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .xhigh: "xhigh"
        case .max: "max"
        case .other(let value): value
        }
    }
}

extension Datadog.AiGatewayRoutingRuleTarget.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "model": .model
            case "routing-rule": .routingRule
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .model: "model"
        case .routingRule: "routing-rule"
        case .other(let value): value
        }
    }
}

extension Datadog.AiGatewayRoutingRuleTarget {
    public enum ReasoningLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case minimal
        case low
        case medium
        case high
        case xhigh
        case max
        case other(String)
    }
}

extension Datadog.AiGatewayRoutingRuleTarget {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case model
        case routingRule
        case other(String)
    }
}
