public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostCurrencyResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.CostCurrency]

        public init(data: [Datadog.CostCurrency]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostMetricsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.CostMetric]

        public init(data: [Datadog.CostMetric]) {
            self.data = data
        }
    }
}
