public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesCoverageRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var branch: String?
        public var changedOnly: Bool?
        public var codeowner: String?
        public var commitSha: String?
        public var flag: String?
        public var prNumber: Int64?
        public var repositoryId: String?
        public var repositoryUrl: String?
        public var service: String?

        public init(
            branch: String? = nil,
            changedOnly: Bool? = nil,
            codeowner: String? = nil,
            commitSha: String? = nil,
            flag: String? = nil,
            prNumber: Int64? = nil,
            repositoryId: String? = nil,
            repositoryUrl: String? = nil,
            service: String? = nil
        ) {
            self.branch = branch
            self.changedOnly = changedOnly
            self.codeowner = codeowner
            self.commitSha = commitSha
            self.flag = flag
            self.prNumber = prNumber
            self.repositoryId = repositoryId
            self.repositoryUrl = repositoryUrl
            self.service = service
        }
    }
}
