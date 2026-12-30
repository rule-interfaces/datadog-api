public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayBudgetInstanceAttributes: Hashable, Sendable, JSON.Coded {
        public var budgetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var effectiveCapacityMicrocents: Int64
        public var instanceKey: String
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var spendMicrocents: Int64
        public var splitDims: [String: String]
        public var windowStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            budgetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            effectiveCapacityMicrocents: Int64,
            instanceKey: String,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            spendMicrocents: Int64,
            splitDims: [String: String],
            windowStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.budgetId = budgetId
            self.effectiveCapacityMicrocents = effectiveCapacityMicrocents
            self.instanceKey = instanceKey
            self.modifiedAt = modifiedAt
            self.spendMicrocents = spendMicrocents
            self.splitDims = splitDims
            self.windowStart = windowStart
        }
    }
}
