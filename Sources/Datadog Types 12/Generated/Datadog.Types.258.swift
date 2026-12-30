public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricAssetNotebookRelationships: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.MetricAssetNotebookRelationship]?

        public init(data: [Datadog.MetricAssetNotebookRelationship]? = nil) {
            self.data = data
        }
    }
}
