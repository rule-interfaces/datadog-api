public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseTypeResourceAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var emoji: String?

        public init(name: String, deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, description: String? = nil, emoji: String? = nil) {
            self.name = name
            self.deletedAt = deletedAt
            self.description = description
            self.emoji = emoji
        }
    }
}
