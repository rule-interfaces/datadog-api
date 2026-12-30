public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseUpdateCommentAttributes: Hashable, Sendable, JSON.Coded {
        public var comment: String
        public var attachmentIds: [String]?

        public init(comment: String, attachmentIds: [String]? = nil) {
            self.comment = comment
            self.attachmentIds = attachmentIds
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseAssignAttributes: Hashable, Sendable, JSON.Coded {
        public var assigneeId: String

        public init(assigneeId: String) {
            self.assigneeId = assigneeId
        }
    }
}
