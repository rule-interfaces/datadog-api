public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebIntegrationAccountsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.WebIntegrationAccountResponseData]?

        public init(data: [Datadog.WebIntegrationAccountResponseData]? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebIntegrationAccountResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.WebIntegrationAccountResponseData?

        public init(data: Datadog.WebIntegrationAccountResponseData? = nil) {
            self.data = data
        }
    }
}
