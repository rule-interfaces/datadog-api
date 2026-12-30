public import Coder
public import Datadog_Types_1
public import Datadog_Types_9
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelAutomaticPricing: Hashable, Sendable, JSON.Coded {
        public var lastValidatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var observedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var rates: [Datadog.AiGatewayModelAutomaticPricingRate]
        public var source: Datadog.AiGatewayModelAutomaticPricingSource
        public var stale: Bool
        public var mapping: Datadog.AiGatewayModelAutomaticPricingMapping?
        public var modeTriggers: [Datadog.AiGatewayModelAutomaticPricingModeTrigger]?

        public init(
            lastValidatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            observedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            rates: [Datadog.AiGatewayModelAutomaticPricingRate],
            source: Datadog.AiGatewayModelAutomaticPricingSource,
            stale: Bool,
            mapping: Datadog.AiGatewayModelAutomaticPricingMapping? = nil,
            modeTriggers: [Datadog.AiGatewayModelAutomaticPricingModeTrigger]? = nil
        ) {
            self.lastValidatedAt = lastValidatedAt
            self.observedAt = observedAt
            self.rates = rates
            self.source = source
            self.stale = stale
            self.mapping = mapping
            self.modeTriggers = modeTriggers
        }
    }
}
