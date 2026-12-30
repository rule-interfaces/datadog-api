public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricAssetDashboardRelationships: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.MetricAssetDashboardRelationship]?

        public init(data: [Datadog.MetricAssetDashboardRelationship]? = nil) {
            self.data = data
        }
    }
}
