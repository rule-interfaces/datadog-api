public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayBudgetListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.AiGatewayBudgetListResource]

        public init(data: [Datadog.AiGatewayBudgetListResource]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayBudgetResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiGatewayBudgetResource

        public init(data: Datadog.AiGatewayBudgetResource) {
            self.data = data
        }
    }
}
