public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIComplianceIntegrationAccountsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.OpenAIComplianceIntegrationAccountResponseData]

        public init(data: [Datadog.OpenAIComplianceIntegrationAccountResponseData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIComplianceIntegrationAccountResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OpenAIComplianceIntegrationAccountResponseData

        @inline(never)
        public init(data: Datadog.OpenAIComplianceIntegrationAccountResponseData) {
            self.data = data
        }
    }
}
