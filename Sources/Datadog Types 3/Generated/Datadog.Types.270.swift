public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureFlagStalenessCodeReference: Hashable, Sendable, JSON.Coded {
        public var files: [String]?
        public var repoUrl: String?
        public var scmRepositoryId: String?

        public init(files: [String]? = nil, repoUrl: String? = nil, scmRepositoryId: String? = nil) {
            self.files = files
            self.repoUrl = repoUrl
            self.scmRepositoryId = scmRepositoryId
        }
    }
}
