public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIUsageAndCostsIntegrationAccountsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.OpenAIUsageAndCostsIntegrationAccountResponseData]

        public init(data: [Datadog.OpenAIUsageAndCostsIntegrationAccountResponseData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIUsageAndCostsIntegrationAccountResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OpenAIUsageAndCostsIntegrationAccountResponseData

        public init(data: Datadog.OpenAIUsageAndCostsIntegrationAccountResponseData) {
            self.data = data
        }
    }
}
