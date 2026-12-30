public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScaRequestDataAttributesCommit: Hashable, Sendable, JSON.Coded {
        public var authorDate: String?
        public var authorEmail: String?
        public var authorName: String?
        public var branch: String?
        public var committerEmail: String?
        public var committerName: String?
        public var sha: String?

        public init(
            authorDate: String? = nil,
            authorEmail: String? = nil,
            authorName: String? = nil,
            branch: String? = nil,
            committerEmail: String? = nil,
            committerName: String? = nil,
            sha: String? = nil
        ) {
            self.authorDate = authorDate
            self.authorEmail = authorEmail
            self.authorName = authorName
            self.branch = branch
            self.committerEmail = committerEmail
            self.committerName = committerName
            self.sha = sha
        }
    }
}
