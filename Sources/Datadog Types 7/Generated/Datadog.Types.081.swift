public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpansListResponseLinks: Hashable, Sendable, JSON.Coded {
        public var next: String?

        public init(next: String? = nil) {
            self.next = next
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedDashboardInvitesMetaPage: Hashable, Sendable, JSON.Coded {
        public var totalCount: Int64?

        public init(totalCount: Int64? = nil) {
            self.totalCount = totalCount
        }
    }
}
