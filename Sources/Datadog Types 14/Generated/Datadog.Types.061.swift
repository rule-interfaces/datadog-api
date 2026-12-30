public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedDashboardInvitesMeta: Hashable, Sendable, JSON.Coded {
        public var page: Datadog.SharedDashboardInvitesMetaPage?

        public init(page: Datadog.SharedDashboardInvitesMetaPage? = nil) {
            self.page = page
        }
    }
}
