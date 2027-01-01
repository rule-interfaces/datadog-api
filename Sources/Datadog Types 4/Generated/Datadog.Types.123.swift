public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentNotificationTemplateAttributes: Hashable, Sendable, JSON.Coded {
        public var category: String
        public var content: String
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var subject: String

        public init(category: String, content: String, created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, name: String, subject: String) {
            self.category = category
            self.content = content
            self.created = created
            self.modified = modified
            self.name = name
            self.subject = subject
        }
    }
}
