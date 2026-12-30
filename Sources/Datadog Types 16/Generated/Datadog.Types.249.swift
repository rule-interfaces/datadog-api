public import Coder
public import Datadog_Types_1
public import Datadog_Types_9
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayRoutingRuleAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var routeId: Int64
        public var tiers: [Datadog.AiGatewayRoutingRuleTier]
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?
        public var displayName: String?
        public var fallbackStatusCodes: [Int32]?
        public var repairReason: Datadog.AiGatewayRoutingRuleAttributes.RepairReason?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            routeId: Int64,
            tiers: [Datadog.AiGatewayRoutingRuleTier],
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            displayName: String? = nil,
            fallbackStatusCodes: [Int32]? = nil,
            repairReason: Datadog.AiGatewayRoutingRuleAttributes.RepairReason? = nil
        ) {
            self.createdAt = createdAt
            self.routeId = routeId
            self.tiers = tiers
            self.updatedAt = updatedAt
            self.description = description
            self.displayName = displayName
            self.fallbackStatusCodes = fallbackStatusCodes
            self.repairReason = repairReason
        }
    }
}

extension Datadog.AiGatewayRoutingRuleAttributes.RepairReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "decision_provider_removed": .decisionProviderRemoved
            case "unsupported_ordering": .unsupportedOrdering
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .decisionProviderRemoved: "decision_provider_removed"
        case .unsupportedOrdering: "unsupported_ordering"
        case .other(let value): value
        }
    }
}

extension Datadog.AiGatewayRoutingRuleAttributes {
    public enum RepairReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case decisionProviderRemoved
        case unsupportedOrdering
        case other(String)
    }
}
