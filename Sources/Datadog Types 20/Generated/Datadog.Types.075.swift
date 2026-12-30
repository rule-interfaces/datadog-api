public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureOpenAIIntegrationAccountsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.AzureOpenAIIntegrationAccountResponseData]

        public init(data: [Datadog.AzureOpenAIIntegrationAccountResponseData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureOpenAIIntegrationAccountResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AzureOpenAIIntegrationAccountResponseData

        public init(data: Datadog.AzureOpenAIIntegrationAccountResponseData) {
            self.data = data
        }
    }
}
