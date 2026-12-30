public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflareAccountsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.CloudflareAccountResponseData]?

        public init(data: [Datadog.CloudflareAccountResponseData]? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflareAccountResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CloudflareAccountResponseData?

        public init(data: Datadog.CloudflareAccountResponseData? = nil) {
            self.data = data
        }
    }
}
