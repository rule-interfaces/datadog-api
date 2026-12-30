public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseViewAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var query: String
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var npRuleId: String?

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, name: String, query: String, modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, npRuleId: String? = nil) {
            self.createdAt = createdAt
            self.name = name
            self.query = query
            self.modifiedAt = modifiedAt
            self.npRuleId = npRuleId
        }
    }
}
