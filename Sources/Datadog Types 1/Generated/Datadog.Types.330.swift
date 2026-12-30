public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CIAppGitInfo: Hashable, Sendable, JSON.Coded {
        public var authorEmail: String
        public var repositoryUrl: String
        public var sha: String
        public var authorName: String?
        public var authorTime: String?
        public var branch: String?
        public var commitTime: String?
        public var committerEmail: String?
        public var committerName: String?
        public var defaultBranch: String?
        public var message: String?
        public var tag: String?

        public init(
            authorEmail: String,
            repositoryUrl: String,
            sha: String,
            authorName: String? = nil,
            authorTime: String? = nil,
            branch: String? = nil,
            commitTime: String? = nil,
            committerEmail: String? = nil,
            committerName: String? = nil,
            defaultBranch: String? = nil,
            message: String? = nil,
            tag: String? = nil
        ) {
            self.authorEmail = authorEmail
            self.repositoryUrl = repositoryUrl
            self.sha = sha
            self.authorName = authorName
            self.authorTime = authorTime
            self.branch = branch
            self.commitTime = commitTime
            self.committerEmail = committerEmail
            self.committerName = committerName
            self.defaultBranch = defaultBranch
            self.message = message
            self.tag = tag
        }
    }
}
