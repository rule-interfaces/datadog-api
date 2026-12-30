public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateOpenAPIResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateOpenAPIResponseData?

        public init(data: Datadog.CreateOpenAPIResponseData? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayBudgetInstanceDimensionListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.AiGatewayBudgetInstanceDimensionResource]

        public init(data: [Datadog.AiGatewayBudgetInstanceDimensionResource]) {
            self.data = data
        }
    }
}
