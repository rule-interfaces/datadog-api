public import Coder
import Coder_Macros
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RelationMeta: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("definedBy")
        public var definedBy: String?
        @Named("modifiedAt")
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var source: String?

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, definedBy: String? = nil, modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, source: String? = nil) {
            self.createdAt = createdAt
            self.definedBy = definedBy
            self.modifiedAt = modifiedAt
            self.source = source
        }
    }
}
