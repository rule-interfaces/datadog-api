public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayBudgetInstancesSummaryResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiGatewayBudgetInstancesSummaryResource

        public init(data: Datadog.AiGatewayBudgetInstancesSummaryResource) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayBudgetInstanceListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.AiGatewayBudgetInstanceResource]
        public var meta: Datadog.AiGatewayRestrictedDetailsMeta?

        public init(data: [Datadog.AiGatewayBudgetInstanceResource], meta: Datadog.AiGatewayRestrictedDetailsMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
