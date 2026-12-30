public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayBudgetInstanceCapacityOverrideData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiGatewayBudgetInstanceCapacityOverrideAttributes
        public let type: Datadog.AiGatewayBudgetInstanceCapacityOverrideData.TypeValue

        public init(attributes: Datadog.AiGatewayBudgetInstanceCapacityOverrideAttributes) {
            self.attributes = attributes
            self.type = .budgetInstances
        }

        private init(attributes: Datadog.AiGatewayBudgetInstanceCapacityOverrideAttributes, type: Datadog.AiGatewayBudgetInstanceCapacityOverrideData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.AiGatewayBudgetInstanceCapacityOverrideData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiGatewayBudgetInstanceCapacityOverrideData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case budgetInstances = "budget-instances"
    }
}
