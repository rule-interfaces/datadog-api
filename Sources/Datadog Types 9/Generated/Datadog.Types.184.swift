public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayRoutingRuleTierRequest: Hashable, Sendable, JSON.Coded {
        public var targets: [Datadog.AiGatewayRoutingRuleTargetRequest]
        public var classifier: Datadog.AiGatewayRoutingClassifierRequest?
        public var ordering: Datadog.AiGatewayRoutingRuleTierRequest.Ordering?

        public init(
            targets: [Datadog.AiGatewayRoutingRuleTargetRequest],
            classifier: Datadog.AiGatewayRoutingClassifierRequest? = nil,
            ordering: Datadog.AiGatewayRoutingRuleTierRequest.Ordering? = nil
        ) {
            self.targets = targets
            self.classifier = classifier
            self.ordering = ordering
        }
    }
}

extension Datadog.AiGatewayRoutingRuleTierRequest.Ordering {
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

extension Datadog.AiGatewayRoutingRuleTierRequest {
    public enum Ordering: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case configured
        case weightedAffinity
        case classified
        case other(String)
    }
}
