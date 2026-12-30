public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct SecurityAgentGlobalKnowledgeAttributes: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var version: Int64
        public var authorUuid: String?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(content: String, version: Int64, authorUuid: String? = nil, modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.content = content
            self.version = version
            self.authorUuid = authorUuid
            self.modifiedAt = modifiedAt
        }
    }
}
