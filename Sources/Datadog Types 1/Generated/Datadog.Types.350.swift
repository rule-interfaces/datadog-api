public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionQuerySpecConnectionGroup: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var tags: [String]?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, tags: [String]? = nil) {
            self.id = id
            self.tags = tags
        }
    }
}
