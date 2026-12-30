public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayBudgetInstancesSummaryResource: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiGatewayBudgetInstancesSummaryAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.AiGatewayBudgetInstancesSummaryResource.TypeValue

        public init(attributes: Datadog.AiGatewayBudgetInstancesSummaryAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .budgetInstancesSummary
        }

        private init(attributes: Datadog.AiGatewayBudgetInstancesSummaryAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.AiGatewayBudgetInstancesSummaryResource.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AiGatewayBudgetInstancesSummaryResource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiGatewayBudgetInstancesSummaryResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case budgetInstancesSummary = "budget-instances-summary"
    }
}
