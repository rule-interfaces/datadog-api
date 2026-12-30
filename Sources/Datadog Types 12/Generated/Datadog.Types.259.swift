public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricAssetSLORelationships: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.MetricAssetSLORelationship]?

        public init(data: [Datadog.MetricAssetSLORelationship]? = nil) {
            self.data = data
        }
    }
}
