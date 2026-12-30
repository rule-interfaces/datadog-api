public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedDashboardRelationships: Hashable, Sendable, JSON.Coded {
        public var dashboard: Datadog.SharedDashboardRelationshipDashboard
        public var sharer: Datadog.SharedDashboardRelationshipSharer

        public init(dashboard: Datadog.SharedDashboardRelationshipDashboard, sharer: Datadog.SharedDashboardRelationshipSharer) {
            self.dashboard = dashboard
            self.sharer = sharer
        }
    }
}
