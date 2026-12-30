public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct AiGatewayBudgetPeriodAttributes: Hashable, Sendable, JSON.Coded {
        public var budgetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var currentSpendMicrocents: Int64
        public var defaultCapacityMicrocents: Int64
        public var effectiveCapacityMicrocents: Int64
        public var windowEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var windowStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var monitorId: Int64?

        public init(
            budgetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            currentSpendMicrocents: Int64,
            defaultCapacityMicrocents: Int64,
            effectiveCapacityMicrocents: Int64,
            windowEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            windowStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            monitorId: Int64? = nil
        ) {
            self.budgetId = budgetId
            self.currentSpendMicrocents = currentSpendMicrocents
            self.defaultCapacityMicrocents = defaultCapacityMicrocents
            self.effectiveCapacityMicrocents = effectiveCapacityMicrocents
            self.windowEnd = windowEnd
            self.windowStart = windowStart
            self.monitorId = monitorId
        }
    }
}
