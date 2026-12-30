public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DORAFailureRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var startedAt: Int64
        public var customTags: [String]?
        public var env: String?
        public var finishedAt: Int64?
        public var git: Datadog.DORAGitInfo?
        public var id: String?
        public var name: String?
        public var services: [String]?
        public var severity: String?
        public var team: String?
        public var version: String?

        public init(
            startedAt: Int64,
            customTags: [String]? = nil,
            env: String? = nil,
            finishedAt: Int64? = nil,
            git: Datadog.DORAGitInfo? = nil,
            id: String? = nil,
            name: String? = nil,
            services: [String]? = nil,
            severity: String? = nil,
            team: String? = nil,
            version: String? = nil
        ) {
            self.startedAt = startedAt
            self.customTags = customTags
            self.env = env
            self.finishedAt = finishedAt
            self.git = git
            self.id = id
            self.name = name
            self.services = services
            self.severity = severity
            self.team = team
            self.version = version
        }
    }
}
