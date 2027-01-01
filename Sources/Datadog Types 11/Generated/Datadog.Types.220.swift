public import Coder
public import Datadog_Types_1
public import Datadog_Types_3
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct FolderNotebookAttributes: Hashable, Sendable, JSON.Coded {
        public var author: Datadog.FolderAuthor?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var notebookType: String?
        public var tags: [String]?
        public var title: String?

        public init(author: Datadog.FolderAuthor? = nil, modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, notebookType: String? = nil, tags: [String]? = nil, title: String? = nil) {
            self.author = author
            self.modifiedAt = modifiedAt
            self.notebookType = notebookType
            self.tags = tags
            self.title = title
        }
    }
}
