public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemediationGroupPackageUpdate: Hashable, Sendable, JSON.Coded {
        public var advisoryCount: Int64
        public var ecosystem: String
        public var exploitableCveCount: Int64
        public var fileCount: Int64
        public var packageName: String
        public var repositoryId: String
        public var targetVersion: String?

        public init(advisoryCount: Int64, ecosystem: String, exploitableCveCount: Int64, fileCount: Int64, packageName: String, repositoryId: String, targetVersion: String? = nil) {
            self.advisoryCount = advisoryCount
            self.ecosystem = ecosystem
            self.exploitableCveCount = exploitableCveCount
            self.fileCount = fileCount
            self.packageName = packageName
            self.repositoryId = repositoryId
            self.targetVersion = targetVersion
        }
    }
}
