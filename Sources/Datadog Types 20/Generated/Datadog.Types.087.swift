public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfluentAccountsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.ConfluentAccountResponseData]?

        public init(data: [Datadog.ConfluentAccountResponseData]? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfluentAccountResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ConfluentAccountResponseData?

        public init(data: Datadog.ConfluentAccountResponseData? = nil) {
            self.data = data
        }
    }
}
