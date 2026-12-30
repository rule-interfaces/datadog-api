public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitHubCostsIntegrationAccountsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.GitHubCostsIntegrationAccountResponseData]

        public init(data: [Datadog.GitHubCostsIntegrationAccountResponseData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GitHubCostsIntegrationAccountResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GitHubCostsIntegrationAccountResponseData

        public init(data: Datadog.GitHubCostsIntegrationAccountResponseData) {
            self.data = data
        }
    }
}
