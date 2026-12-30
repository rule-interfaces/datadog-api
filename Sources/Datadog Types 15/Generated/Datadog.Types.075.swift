public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayBudgetInstanceDimensionResource: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiGatewayBudgetInstanceDimensionAttributes
        public var id: String
        public let type: Datadog.AiGatewayBudgetInstanceDimensionResource.TypeValue

        public init(attributes: Datadog.AiGatewayBudgetInstanceDimensionAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .budgetInstanceDimensions
        }

        private init(attributes: Datadog.AiGatewayBudgetInstanceDimensionAttributes, id: String, type: Datadog.AiGatewayBudgetInstanceDimensionResource.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AiGatewayBudgetInstanceDimensionResource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiGatewayBudgetInstanceDimensionResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case budgetInstanceDimensions = "budget-instance-dimensions"
    }
}
