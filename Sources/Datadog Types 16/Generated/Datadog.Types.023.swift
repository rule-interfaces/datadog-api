public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BudgetValidationResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.BudgetValidationResponseData?

        public init(data: Datadog.BudgetValidationResponseData? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudCostAccountsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.CloudCostAccount]

        public init(data: [Datadog.CloudCostAccount]) {
            self.data = data
        }
    }
}
