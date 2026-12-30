public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAICodexIntegrationAccountsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.OpenAICodexIntegrationAccountResponseData]

        public init(data: [Datadog.OpenAICodexIntegrationAccountResponseData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAICodexIntegrationAccountResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OpenAICodexIntegrationAccountResponseData

        public init(data: Datadog.OpenAICodexIntegrationAccountResponseData) {
            self.data = data
        }
    }
}
