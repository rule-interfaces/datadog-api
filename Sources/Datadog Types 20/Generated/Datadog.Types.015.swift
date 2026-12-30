public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountFiltersResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AccountFilters?

        public init(data: Datadog.AccountFilters? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostAnomalyResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CostAnomalyResponseData?

        public init(data: Datadog.CostAnomalyResponseData? = nil) {
            self.data = data
        }
    }
}
