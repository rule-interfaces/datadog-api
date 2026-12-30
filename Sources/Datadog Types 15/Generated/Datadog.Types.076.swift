public import Coder
public import Datadog_Types_1
public import Datadog_Types_9
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayBudgetListResource: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiGatewayBudgetListAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.AiGatewayBudgetListResource.TypeValue

        public init(attributes: Datadog.AiGatewayBudgetListAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .budgets
        }

        private init(attributes: Datadog.AiGatewayBudgetListAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.AiGatewayBudgetListResource.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AiGatewayBudgetListResource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiGatewayBudgetListResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case budgets
    }
}
