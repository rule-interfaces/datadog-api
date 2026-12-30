public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMConfigAttributes: Hashable, Sendable, JSON.Coded {
        public var enforcedApplicationTags: Bool
        public var retentionFiltersEnabled: Bool
        public var disabled: Bool?
        public var enforcedApplicationTagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var enforcedApplicationTagsUpdatedBy: String?
        public var ootbMetricsVersion: Int64?
        public var ootbMetricsVersionInstalledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var retentionFiltersEnabledUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var retentionFiltersEnabledUpdatedBy: String?

        public init(
            enforcedApplicationTags: Bool,
            retentionFiltersEnabled: Bool,
            disabled: Bool? = nil,
            enforcedApplicationTagsUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            enforcedApplicationTagsUpdatedBy: String? = nil,
            ootbMetricsVersion: Int64? = nil,
            ootbMetricsVersionInstalledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            retentionFiltersEnabledUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            retentionFiltersEnabledUpdatedBy: String? = nil
        ) {
            self.enforcedApplicationTags = enforcedApplicationTags
            self.retentionFiltersEnabled = retentionFiltersEnabled
            self.disabled = disabled
            self.enforcedApplicationTagsUpdatedAt = enforcedApplicationTagsUpdatedAt
            self.enforcedApplicationTagsUpdatedBy = enforcedApplicationTagsUpdatedBy
            self.ootbMetricsVersion = ootbMetricsVersion
            self.ootbMetricsVersionInstalledAt = ootbMetricsVersionInstalledAt
            self.retentionFiltersEnabledUpdatedAt = retentionFiltersEnabledUpdatedAt
            self.retentionFiltersEnabledUpdatedBy = retentionFiltersEnabledUpdatedBy
        }
    }
}
