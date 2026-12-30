public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnDemandConcurrencyCapResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OnDemandConcurrencyCap?

        public init(data: Datadog.OnDemandConcurrencyCap? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonthlyResourcesResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.MonthlyResource]?
        public var meta: Datadog.MonthlyResourcesMetadata?

        public init(data: [Datadog.MonthlyResource]? = nil, meta: Datadog.MonthlyResourcesMetadata? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
