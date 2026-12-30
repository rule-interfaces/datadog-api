public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayBudgetCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiGatewayBudgetCreateAttributes
        public let type: Datadog.AiGatewayBudgetCreateData.TypeValue

        public init(attributes: Datadog.AiGatewayBudgetCreateAttributes) {
            self.attributes = attributes
            self.type = .budgets
        }

        private init(attributes: Datadog.AiGatewayBudgetCreateAttributes, type: Datadog.AiGatewayBudgetCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.AiGatewayBudgetCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiGatewayBudgetCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case budgets
    }
}
