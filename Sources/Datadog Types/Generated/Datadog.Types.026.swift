public import Datadog_Types_1
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSAccountsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.AWSAccountResponseData]

        public init(data: [Datadog.AWSAccountResponseData]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSAccountResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AWSAccountResponseData

        public init(data: Datadog.AWSAccountResponseData) {
            self.data = data
        }
    }
}
