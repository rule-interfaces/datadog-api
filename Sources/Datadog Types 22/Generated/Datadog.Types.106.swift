public import Datadog_Types_1
public import Datadog_Types_14
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedDashboardInvites: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SharedDashboardInvitesData
        public var meta: Datadog.SharedDashboardInvitesMeta?

        public init(data: Datadog.SharedDashboardInvitesData, meta: Datadog.SharedDashboardInvitesMeta? = nil) {
            self.data = data
            self.meta = meta
        }
    }
}
