public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DORADeploymentRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var finishedAt: Int64
        public var service: String
        public var startedAt: Int64
        public var customTags: [String]?
        public var env: String?
        public var git: Datadog.DORAGitInfo?
        public var id: String?
        public var team: String?
        public var version: String?

        public init(
            finishedAt: Int64,
            service: String,
            startedAt: Int64,
            customTags: [String]? = nil,
            env: String? = nil,
            git: Datadog.DORAGitInfo? = nil,
            id: String? = nil,
            team: String? = nil,
            version: String? = nil
        ) {
            self.finishedAt = finishedAt
            self.service = service
            self.startedAt = startedAt
            self.customTags = customTags
            self.env = env
            self.git = git
            self.id = id
            self.team = team
            self.version = version
        }
    }
}
