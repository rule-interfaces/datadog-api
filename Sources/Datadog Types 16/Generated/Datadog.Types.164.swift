public import Coder
public import Datadog_Types_1
public import Datadog_Types_9
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayRoutingRuleReplaceAttributes: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var displayName: String?
        public var expectedUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var fallbackStatusCodes: [Int32]?
        public var removedTargetIds: [Int64]?
        public var tiers: [Datadog.AiGatewayRoutingRuleTierRequest]?

        public init(
            description: String? = nil,
            displayName: String? = nil,
            expectedUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fallbackStatusCodes: [Int32]? = nil,
            removedTargetIds: [Int64]? = nil,
            tiers: [Datadog.AiGatewayRoutingRuleTierRequest]? = nil
        ) {
            self.description = description
            self.displayName = displayName
            self.expectedUpdatedAt = expectedUpdatedAt
            self.fallbackStatusCodes = fallbackStatusCodes
            self.removedTargetIds = removedTargetIds
            self.tiers = tiers
        }
    }
}
