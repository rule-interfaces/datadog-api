public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClaudeComplianceIntegrationAccountsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ClaudeComplianceIntegrationAccountResponseData]

        public init(data: [Datadog.ClaudeComplianceIntegrationAccountResponseData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClaudeComplianceIntegrationAccountResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ClaudeComplianceIntegrationAccountResponseData

        public init(data: Datadog.ClaudeComplianceIntegrationAccountResponseData) {
            self.data = data
        }
    }
}
