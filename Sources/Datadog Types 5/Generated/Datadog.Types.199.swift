public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NebiusCloudIntegrationAccountMetricsConfigResponse: Hashable, Sendable, JSON.Coded {
        public var clusterFilters: [String]?

        public init(clusterFilters: [String]? = nil) {
            self.clusterFilters = clusterFilters
        }
    }
}
