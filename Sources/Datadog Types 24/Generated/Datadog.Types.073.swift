public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnowflakeIntegrationAccountsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.SnowflakeIntegrationAccountResponseData]

        public init(data: [Datadog.SnowflakeIntegrationAccountResponseData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SnowflakeIntegrationAccountResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SnowflakeIntegrationAccountResponseData

        public init(data: Datadog.SnowflakeIntegrationAccountResponseData) {
            self.data = data
        }
    }
}
