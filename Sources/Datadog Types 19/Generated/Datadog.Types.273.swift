public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestResultGit: Hashable, Sendable, JSON.Coded {
        public var branch: String?
        public var commit: Datadog.SyntheticsTestResultGitCommit?
        public var repositoryUrl: String?

        public init(branch: String? = nil, commit: Datadog.SyntheticsTestResultGitCommit? = nil, repositoryUrl: String? = nil) {
            self.branch = branch
            self.commit = commit
            self.repositoryUrl = repositoryUrl
        }
    }
}
