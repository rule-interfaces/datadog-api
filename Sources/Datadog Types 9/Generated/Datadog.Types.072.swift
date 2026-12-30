public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayBudgetInstanceResource: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiGatewayBudgetInstanceAttributes
        public var id: String
        public let type: Datadog.AiGatewayBudgetInstanceResource.TypeValue

        public init(attributes: Datadog.AiGatewayBudgetInstanceAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .budgetInstances
        }

        private init(attributes: Datadog.AiGatewayBudgetInstanceAttributes, id: String, type: Datadog.AiGatewayBudgetInstanceResource.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AiGatewayBudgetInstanceResource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiGatewayBudgetInstanceResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case budgetInstances = "budget-instances"
    }
}
