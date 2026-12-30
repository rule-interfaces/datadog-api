public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreWeaveCloudIntegrationAccountsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.CoreWeaveCloudIntegrationAccountResponseData]

        public init(data: [Datadog.CoreWeaveCloudIntegrationAccountResponseData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CoreWeaveCloudIntegrationAccountResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CoreWeaveCloudIntegrationAccountResponseData

        public init(data: Datadog.CoreWeaveCloudIntegrationAccountResponseData) {
            self.data = data
        }
    }
}
