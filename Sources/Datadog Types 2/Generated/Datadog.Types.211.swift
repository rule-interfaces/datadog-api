public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DORAGitInfoResponse: Hashable, Sendable, JSON.Coded {
        public var commitSha: String
        public var repositoryId: String

        public init(commitSha: String, repositoryId: String) {
            self.commitSha = commitSha
            self.repositoryId = repositoryId
        }
    }
}
