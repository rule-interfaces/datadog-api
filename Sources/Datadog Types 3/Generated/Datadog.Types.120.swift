public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GlobalIncidentSettingsAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var analyticsDashboardId: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(analyticsDashboardId: String, created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.analyticsDashboardId = analyticsDashboardId
            self.created = created
            self.modified = modified
        }
    }
}
