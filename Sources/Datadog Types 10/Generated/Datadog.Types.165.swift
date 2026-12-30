public import Coder
public import Datadog_Types_1
public import Datadog_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DashboardUsageAttributes: Hashable, Sendable, JSON.Coded {
        public var orgId: Int64
        public var author: Datadog.DashboardUsageUser?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var dashboardQualityScore: Double?
        public var editedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var teams: [String]?
        public var title: String?
        public var totalViews: Int64?
        public var totalViewsByType: [String: Int64]?
        public var viewedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var viewer: Datadog.DashboardUsageUser?
        public var widgetCount: Int64?
        public var widgetCountByType: [String: Int64]?

        public init(
            orgId: Int64,
            author: Datadog.DashboardUsageUser? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            dashboardQualityScore: Double? = nil,
            editedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            teams: [String]? = nil,
            title: String? = nil,
            totalViews: Int64? = nil,
            totalViewsByType: [String: Int64]? = nil,
            viewedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            viewer: Datadog.DashboardUsageUser? = nil,
            widgetCount: Int64? = nil,
            widgetCountByType: [String: Int64]? = nil
        ) {
            self.orgId = orgId
            self.author = author
            self.createdAt = createdAt
            self.dashboardQualityScore = dashboardQualityScore
            self.editedAt = editedAt
            self.teams = teams
            self.title = title
            self.totalViews = totalViews
            self.totalViewsByType = totalViewsByType
            self.viewedAt = viewedAt
            self.viewer = viewer
            self.widgetCount = widgetCount
            self.widgetCountByType = widgetCountByType
        }
    }
}
