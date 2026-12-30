public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultGitCommit: Hashable, Sendable, JSON.Coded {
        public var author: Datadog.SyntheticsTestResultGitUser?
        public var committer: Datadog.SyntheticsTestResultGitUser?
        public var message: String?
        public var sha: String?
        public var url: String?

        public init(author: Datadog.SyntheticsTestResultGitUser? = nil, committer: Datadog.SyntheticsTestResultGitUser? = nil, message: String? = nil, sha: String? = nil, url: String? = nil) {
            self.author = author
            self.committer = committer
            self.message = message
            self.sha = sha
            self.url = url
        }
    }
}
