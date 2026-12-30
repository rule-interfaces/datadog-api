public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GCPUsageCostConfigsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.GCPUsageCostConfig]

        public init(data: [Datadog.GCPUsageCostConfig]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GCPUsageCostConfigResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GCPUsageCostConfig?

        public init(data: Datadog.GCPUsageCostConfig? = nil) {
            self.data = data
        }
    }
}
