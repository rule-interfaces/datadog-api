public import Coder
public import Datadog_Types_1
public import Datadog_Types_2
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DORADeploymentObjectAttributes: Hashable, Sendable, JSON.Coded {
        public var service: String
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var customTags: [String]?
        public var env: String?
        public var finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var git: Datadog.DORAGitInfoResponse?
        public var team: String?
        public var version: String?

        public init(
            service: String,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            customTags: [String]? = nil,
            env: String? = nil,
            finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            git: Datadog.DORAGitInfoResponse? = nil,
            team: String? = nil,
            version: String? = nil
        ) {
            self.service = service
            self.startedAt = startedAt
            self.customTags = customTags
            self.env = env
            self.finishedAt = finishedAt
            self.git = git
            self.team = team
            self.version = version
        }
    }
}
