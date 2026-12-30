public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabricksIntegrationAccountsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.DatabricksIntegrationAccountResponseData]

        public init(data: [Datadog.DatabricksIntegrationAccountResponseData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabricksIntegrationAccountResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DatabricksIntegrationAccountResponseData

        public init(data: Datadog.DatabricksIntegrationAccountResponseData) {
            self.data = data
        }
    }
}
