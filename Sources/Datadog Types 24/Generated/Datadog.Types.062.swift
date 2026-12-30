public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatGPTEnterpriseIntegrationAccountsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ChatGPTEnterpriseIntegrationAccountResponseData]

        public init(data: [Datadog.ChatGPTEnterpriseIntegrationAccountResponseData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatGPTEnterpriseIntegrationAccountResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ChatGPTEnterpriseIntegrationAccountResponseData

        public init(data: Datadog.ChatGPTEnterpriseIntegrationAccountResponseData) {
            self.data = data
        }
    }
}
