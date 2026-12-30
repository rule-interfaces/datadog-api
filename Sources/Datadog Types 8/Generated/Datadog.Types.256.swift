public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimelineCellContentCommentAttachment: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deletedBy: String?

        public init(id: String, deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, deletedBy: String? = nil) {
            self.id = id
            self.deletedAt = deletedAt
            self.deletedBy = deletedBy
        }
    }
}
