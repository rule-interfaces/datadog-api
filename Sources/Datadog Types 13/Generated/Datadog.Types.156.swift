public import Coder
public import Datadog_Types_1
public import Datadog_Types_6
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMRetentionQuotaConfigAttributes: Hashable, Sendable, JSON.Coded {
        public let mode: Datadog.RUMRetentionQuotaConfigAttributes.Mode
        public var orgId: Int64
        public var custom: Datadog.RUMRetentionQuotaCustomConfig?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedBy: String?

        public init(orgId: Int64, custom: Datadog.RUMRetentionQuotaCustomConfig? = nil, updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, updatedBy: String? = nil) {
            self.orgId = orgId
            self.custom = custom
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
            self.mode = .custom
        }

        private init(
            mode: Datadog.RUMRetentionQuotaConfigAttributes.Mode,
            orgId: Int64,
            custom: Datadog.RUMRetentionQuotaCustomConfig?,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            updatedBy: String?
        ) {
            self.mode = mode
            self.orgId = orgId
            self.custom = custom
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
        }
    }
}

extension Datadog.RUMRetentionQuotaConfigAttributes.Mode {
    public var description: String { rawValue }
}

extension Datadog.RUMRetentionQuotaConfigAttributes {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}
