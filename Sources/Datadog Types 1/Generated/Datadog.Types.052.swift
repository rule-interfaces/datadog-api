public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BranchCoverageSummaryRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var branch: String
        public var repositoryId: String?
        public var repositoryUrl: String?

        public init(branch: String, repositoryId: String? = nil, repositoryUrl: String? = nil) {
            self.branch = branch
            self.repositoryId = repositoryId
            self.repositoryUrl = repositoryUrl
        }
    }
}
