public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NebiusCloudIntegrationAccountsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.NebiusCloudIntegrationAccountResponseData]

        public init(data: [Datadog.NebiusCloudIntegrationAccountResponseData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NebiusCloudIntegrationAccountResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.NebiusCloudIntegrationAccountResponseData

        public init(data: Datadog.NebiusCloudIntegrationAccountResponseData) {
            self.data = data
        }
    }
}
