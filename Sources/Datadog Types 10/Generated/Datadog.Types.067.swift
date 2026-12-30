public import Coder
public import Datadog_Types_1
public import Datadog_Types_9
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DashboardList: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var author: Datadog.V1Creator?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dashboardCount: Int64?
        public var id: Int64?
        public var isFavorite: Bool?
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var type: String?

        public init(
            name: String,
            author: Datadog.V1Creator? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dashboardCount: Int64? = nil,
            id: Int64? = nil,
            isFavorite: Bool? = nil,
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            type: String? = nil
        ) {
            self.name = name
            self.author = author
            self.created = created
            self.dashboardCount = dashboardCount
            self.id = id
            self.isFavorite = isFavorite
            self.modified = modified
            self.type = type
        }
    }
}
