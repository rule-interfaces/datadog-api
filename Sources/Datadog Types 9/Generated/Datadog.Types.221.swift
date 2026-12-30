public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayRoutingRuleTier: Hashable, Sendable, JSON.Coded {
        public var ordering: Datadog.AiGatewayRoutingRuleTier.Ordering
        public var targets: [Datadog.AiGatewayRoutingRuleTarget]
        public var classifier: Datadog.AiGatewayRoutingClassifier?
        public var orderingIssue: Datadog.AiGatewayRoutingRuleTier.OrderingIssue?

        public init(
            ordering: Datadog.AiGatewayRoutingRuleTier.Ordering,
            targets: [Datadog.AiGatewayRoutingRuleTarget],
            classifier: Datadog.AiGatewayRoutingClassifier? = nil,
            orderingIssue: Datadog.AiGatewayRoutingRuleTier.OrderingIssue? = nil
        ) {
            self.ordering = ordering
            self.targets = targets
            self.classifier = classifier
            self.orderingIssue = orderingIssue
        }
    }
}

extension Datadog.AiGatewayRoutingRuleTier.Ordering {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "configured": .configured
            case "weighted_affinity": .weightedAffinity
            case "classified": .classified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .configured: "configured"
        case .weightedAffinity: "weighted_affinity"
        case .classified: "classified"
        case .other(let value): value
        }
    }
}

extension Datadog.AiGatewayRoutingRuleTier.OrderingIssue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mixed": .mixed
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mixed: "mixed"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Datadog.AiGatewayRoutingRuleTier {
    public enum Ordering: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case configured
        case weightedAffinity
        case classified
        case other(String)
    }
}

extension Datadog.AiGatewayRoutingRuleTier {
    public enum OrderingIssue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mixed
        case unknown
        case other(String)
    }
}
