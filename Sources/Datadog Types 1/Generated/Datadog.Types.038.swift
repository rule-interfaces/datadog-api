public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseCommentAttributes: Hashable, Sendable, JSON.Coded {
        public var comment: String
        public var actionMetadata: JSON?
        public var attachmentIds: [String]?
        public var mentionedUsersUuids: [String]?
        public var parentCellId: String?

        public init(comment: String, actionMetadata: JSON? = nil, attachmentIds: [String]? = nil, mentionedUsersUuids: [String]? = nil, parentCellId: String? = nil) {
            self.comment = comment
            self.actionMetadata = actionMetadata
            self.attachmentIds = attachmentIds
            self.mentionedUsersUuids = mentionedUsersUuids
            self.parentCellId = parentCellId
        }
    }
}
