public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FastlyAccountsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.FastlyAccountResponseData]?

        public init(data: [Datadog.FastlyAccountResponseData]? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FastlyAccountResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FastlyAccountResponseData?

        public init(data: Datadog.FastlyAccountResponseData? = nil) {
            self.data = data
        }
    }
}
