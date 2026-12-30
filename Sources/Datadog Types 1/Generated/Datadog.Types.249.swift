public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationSecurityWafExclusionFilterMetadata: Hashable, Sendable, JSON.Coded {
        public var addedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var addedBy: String?
        public var addedByName: String?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedBy: String?
        public var modifiedByName: String?

        public init(
            addedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            addedBy: String? = nil,
            addedByName: String? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedBy: String? = nil,
            modifiedByName: String? = nil
        ) {
            self.addedAt = addedAt
            self.addedBy = addedBy
            self.addedByName = addedByName
            self.modifiedAt = modifiedAt
            self.modifiedBy = modifiedBy
            self.modifiedByName = modifiedByName
        }
    }
}
