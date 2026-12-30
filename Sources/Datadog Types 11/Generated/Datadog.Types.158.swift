public import Coder
public import Datadog_Types_1
public import Datadog_Types_3
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct FolderAttributes: Hashable, Sendable, JSON.Coded {
        public var authorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var breadcrumbs: [Datadog.FolderBreadcrumb]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var folderCount: Int64
        public var isFavorited: Bool
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var author: Datadog.FolderAuthor?
        public var description: String?
        public var notebookCount: Int64?
        public var query: JSON?
        public var rootFolderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            authorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            breadcrumbs: [Datadog.FolderBreadcrumb],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            folderCount: Int64,
            isFavorited: Bool,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            author: Datadog.FolderAuthor? = nil,
            description: String? = nil,
            notebookCount: Int64? = nil,
            query: JSON? = nil,
            rootFolderId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.authorId = authorId
            self.breadcrumbs = breadcrumbs
            self.createdAt = createdAt
            self.folderCount = folderCount
            self.isFavorited = isFavorited
            self.modifiedAt = modifiedAt
            self.name = name
            self.author = author
            self.description = description
            self.notebookCount = notebookCount
            self.query = query
            self.rootFolderId = rootFolderId
        }
    }
}
