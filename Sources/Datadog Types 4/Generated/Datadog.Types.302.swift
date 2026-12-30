public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IPAllowlistEntryAttributes: Hashable, Sendable, JSON.Coded {
        public var cidrBlock: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var note: String?

        public init(cidrBlock: String? = nil, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, note: String? = nil) {
            self.cidrBlock = cidrBlock
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.note = note
        }
    }
}
