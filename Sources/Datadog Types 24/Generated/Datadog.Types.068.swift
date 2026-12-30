public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIAuditLogsIntegrationAccountsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.OpenAIAuditLogsIntegrationAccountResponseData]

        public init(data: [Datadog.OpenAIAuditLogsIntegrationAccountResponseData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIAuditLogsIntegrationAccountResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OpenAIAuditLogsIntegrationAccountResponseData

        public init(data: Datadog.OpenAIAuditLogsIntegrationAccountResponseData) {
            self.data = data
        }
    }
}
