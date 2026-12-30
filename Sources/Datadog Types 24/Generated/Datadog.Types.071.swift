public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIModelInferenceIntegrationAccountsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.OpenAIModelInferenceIntegrationAccountResponseData]

        public init(data: [Datadog.OpenAIModelInferenceIntegrationAccountResponseData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIModelInferenceIntegrationAccountResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OpenAIModelInferenceIntegrationAccountResponseData

        public init(data: Datadog.OpenAIModelInferenceIntegrationAccountResponseData) {
            self.data = data
        }
    }
}
