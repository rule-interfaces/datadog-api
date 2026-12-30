public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicUsageAndCostsIntegrationAccountsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.AnthropicUsageAndCostsIntegrationAccountResponseData]

        public init(data: [Datadog.AnthropicUsageAndCostsIntegrationAccountResponseData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnthropicUsageAndCostsIntegrationAccountResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AnthropicUsageAndCostsIntegrationAccountResponseData

        public init(data: Datadog.AnthropicUsageAndCostsIntegrationAccountResponseData) {
            self.data = data
        }
    }
}
