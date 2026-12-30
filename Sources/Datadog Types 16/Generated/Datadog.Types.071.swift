public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayRateLimitInstancesSummaryListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.AiGatewayRateLimitInstancesSummaryResource]

        public init(data: [Datadog.AiGatewayRateLimitInstancesSummaryResource]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayRateLimitInstancesSummaryResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AiGatewayRateLimitInstancesSummaryResource

        public init(data: Datadog.AiGatewayRateLimitInstancesSummaryResource) {
            self.data = data
        }
    }
}
