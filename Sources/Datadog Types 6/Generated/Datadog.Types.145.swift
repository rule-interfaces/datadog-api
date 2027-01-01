public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMArchiveConfigAttributes: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var orgId: Int64
        public var retentionDays: Int32?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedBy: String?

        public init(enabled: Bool, orgId: Int64, retentionDays: Int32? = nil, updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, updatedBy: String? = nil) {
            self.enabled = enabled
            self.orgId = orgId
            self.retentionDays = retentionDays
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
        }
    }
}
