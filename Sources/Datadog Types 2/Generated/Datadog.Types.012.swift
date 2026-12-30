public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DashboardDeleteResponse: Hashable, Sendable, JSON.Coded {
        public var deletedDashboardId: String?

        public init(deletedDashboardId: String? = nil) {
            self.deletedDashboardId = deletedDashboardId
        }
    }
}
