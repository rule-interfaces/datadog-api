public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureUCConfigPostRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var actualBillConfig: Datadog.BillConfig
        public var amortizedBillConfig: Datadog.BillConfig
        public var clientId: String
        public var scope: String

        public init(accountId: String, actualBillConfig: Datadog.BillConfig, amortizedBillConfig: Datadog.BillConfig, clientId: String, scope: String) {
            self.accountId = accountId
            self.actualBillConfig = actualBillConfig
            self.amortizedBillConfig = amortizedBillConfig
            self.clientId = clientId
            self.scope = scope
        }
    }
}
