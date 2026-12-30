public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayBudgetPeriodResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiGatewayBudgetPeriodResource

        public init(data: Datadog.AiGatewayBudgetPeriodResource) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayBudgetInstanceResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiGatewayBudgetInstanceResource

        public init(data: Datadog.AiGatewayBudgetInstanceResource) {
            self.data = data
        }
    }
}
