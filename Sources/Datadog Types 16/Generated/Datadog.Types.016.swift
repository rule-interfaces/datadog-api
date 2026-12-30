public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudIntegrationAccountsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.CloudIntegrationAccountResponseData]

        public init(data: [Datadog.CloudIntegrationAccountResponseData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudIntegrationAccountResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CloudIntegrationAccountResponseData

        public init(data: Datadog.CloudIntegrationAccountResponseData) {
            self.data = data
        }
    }
}
