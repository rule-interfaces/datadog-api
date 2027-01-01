import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsCIBatchMetadataGit: Hashable, Sendable, JSON.Coded {
        public var branch: String?
        @Named("commitSha")
        public var commitSha: String?

        public init(branch: String? = nil, commitSha: String? = nil) {
            self.branch = branch
            self.commitSha = commitSha
        }
    }
}
