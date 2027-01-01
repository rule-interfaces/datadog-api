public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayBudgetInstanceDimensionAttributes: Hashable, Sendable, JSON.Coded {
        public var budgetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var dim: String
        public var truncated: Bool
        public var values: [Datadog.AiGatewayBudgetInstanceDimensionValue]
        public var windowStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var restrictedDetails: Bool?

        public init(
            budgetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            dim: String,
            truncated: Bool,
            values: [Datadog.AiGatewayBudgetInstanceDimensionValue],
            windowStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            restrictedDetails: Bool? = nil
        ) {
            self.budgetId = budgetId
            self.dim = dim
            self.truncated = truncated
            self.values = values
            self.windowStart = windowStart
            self.restrictedDetails = restrictedDetails
        }
    }
}
