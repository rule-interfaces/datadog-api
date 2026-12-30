public import Datadog_Types_1
public import Datadog_Types_22
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListConnectionsResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ListConnectionsResponseData?

        public init(data: Datadog.ListConnectionsResponseData? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayModelPricingResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiGatewayModelPricingResponseData

        public init(data: Datadog.AiGatewayModelPricingResponseData) {
            self.data = data
        }
    }
}
