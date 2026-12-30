public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostTagMetadataMonthsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.CostTagMetadataMonth]

        public init(data: [Datadog.CostTagMetadataMonth]) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostOrchestratorsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.CostOrchestrator]

        public init(data: [Datadog.CostOrchestrator]) {
            self.data = data
        }
    }
}
