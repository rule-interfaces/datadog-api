public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayBudgetInstancesSummaryAttributes: Hashable, Sendable, JSON.Coded {
        public var budgetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var exceededCapacityCount: Int64
        public var instanceCount: Int64
        public var overWarningThresholdCount: Int64
        public var totalSpendMicrocents: Int64
        public var windowStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var restrictedDetails: Bool?
        public var totalCapacityMicrocents: Int64?

        public init(
            budgetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            exceededCapacityCount: Int64,
            instanceCount: Int64,
            overWarningThresholdCount: Int64,
            totalSpendMicrocents: Int64,
            windowStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            restrictedDetails: Bool? = nil,
            totalCapacityMicrocents: Int64? = nil
        ) {
            self.budgetId = budgetId
            self.exceededCapacityCount = exceededCapacityCount
            self.instanceCount = instanceCount
            self.overWarningThresholdCount = overWarningThresholdCount
            self.totalSpendMicrocents = totalSpendMicrocents
            self.windowStart = windowStart
            self.restrictedDetails = restrictedDetails
            self.totalCapacityMicrocents = totalCapacityMicrocents
        }
    }
}
