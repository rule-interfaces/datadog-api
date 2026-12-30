public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_16
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListDashboardsUsageResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.DashboardUsage]
        public var meta: Datadog.ListDashboardsUsageResponseMeta
        public var links: Datadog.ListDashboardsUsageResponseLinks?

        public init(data: [Datadog.DashboardUsage], meta: Datadog.ListDashboardsUsageResponseMeta, links: Datadog.ListDashboardsUsageResponseLinks? = nil) {
            self.data = data
            self.meta = meta
            self.links = links
        }
    }
}
