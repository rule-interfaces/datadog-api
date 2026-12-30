public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DORAGitInfo: Hashable, Sendable, JSON.Coded {
        public var commitSha: String
        public var repositoryUrl: String

        public init(commitSha: String, repositoryUrl: String) {
            self.commitSha = commitSha
            self.repositoryUrl = repositoryUrl
        }
    }
}
