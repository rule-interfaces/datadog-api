public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricAssetResponseRelationships: Hashable, Sendable, JSON.Coded {
        public var dashboards: Datadog.MetricAssetDashboardRelationships?
        public var monitors: Datadog.MetricAssetMonitorRelationships?
        public var notebooks: Datadog.MetricAssetNotebookRelationships?
        public var slos: Datadog.MetricAssetSLORelationships?

        public init(
            dashboards: Datadog.MetricAssetDashboardRelationships? = nil,
            monitors: Datadog.MetricAssetMonitorRelationships? = nil,
            notebooks: Datadog.MetricAssetNotebookRelationships? = nil,
            slos: Datadog.MetricAssetSLORelationships? = nil
        ) {
            self.dashboards = dashboards
            self.monitors = monitors
            self.notebooks = notebooks
            self.slos = slos
        }
    }
}
