public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpsgenieServiceResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OpsgenieServiceResponseData

        public init(data: Datadog.OpsgenieServiceResponseData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OktaAccountsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.OktaAccountResponseData]?

        public init(data: [Datadog.OktaAccountResponseData]? = nil) {
            self.data = data
        }
    }
}
