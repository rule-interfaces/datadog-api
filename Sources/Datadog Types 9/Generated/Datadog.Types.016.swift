public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayBudgetInstanceResetData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiGatewayBudgetInstanceResetAttributes
        public let type: Datadog.AiGatewayBudgetInstanceResetData.TypeValue

        public init(attributes: Datadog.AiGatewayBudgetInstanceResetAttributes) {
            self.attributes = attributes
            self.type = .budgetInstances
        }

        private init(attributes: Datadog.AiGatewayBudgetInstanceResetAttributes, type: Datadog.AiGatewayBudgetInstanceResetData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.AiGatewayBudgetInstanceResetData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiGatewayBudgetInstanceResetData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case budgetInstances = "budget-instances"
    }
}
