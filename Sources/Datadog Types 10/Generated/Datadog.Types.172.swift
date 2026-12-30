public import Coder
public import Datadog_Types_1
public import Datadog_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DORAIncidentObjectAttributes: Hashable, Sendable, JSON.Coded {
        public var customTags: [String]?
        public var env: String?
        public var finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var git: Datadog.DORAGitInfo?
        public var name: String?
        public var services: [String]?
        public var severity: String?
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var team: String?
        public var version: String?

        public init(
            customTags: [String]? = nil,
            env: String? = nil,
            finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            git: Datadog.DORAGitInfo? = nil,
            name: String? = nil,
            services: [String]? = nil,
            severity: String? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            team: String? = nil,
            version: String? = nil
        ) {
            self.customTags = customTags
            self.env = env
            self.finishedAt = finishedAt
            self.git = git
            self.name = name
            self.services = services
            self.severity = severity
            self.startedAt = startedAt
            self.team = team
            self.version = version
        }
    }
}
