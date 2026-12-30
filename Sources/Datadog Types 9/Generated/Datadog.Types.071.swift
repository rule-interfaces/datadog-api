public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayBudgetPeriodResource: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiGatewayBudgetPeriodAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.AiGatewayBudgetPeriodResource.TypeValue

        public init(attributes: Datadog.AiGatewayBudgetPeriodAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .budgetPeriods
        }

        private init(attributes: Datadog.AiGatewayBudgetPeriodAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.AiGatewayBudgetPeriodResource.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AiGatewayBudgetPeriodResource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiGatewayBudgetPeriodResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case budgetPeriods = "budget-periods"
    }
}
