public import Coder
public import Datadog_Types_1
public import Datadog_Types_23
public import Datadog_Types_4
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPromptVersionDataAttributes: Hashable, Sendable, JSON.Coded {
        public var promptId: String
        public var promptUuid: String
        public var template: Datadog.LLMObsPromptTemplate
        public var version: Int64
        public var author: String?
        public var authoringTemplate: Datadog.LLMObsPromptTemplate?
        public var config: JSON?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var datasets: [Datadog.LLMObsPromptDataset]?
        public var description: String?
        public var labels: [String]?
        public var lastSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var mlApp: String?
        public var mlApps: [String]?
        public var tags: [String]?
        public var userVersion: String?
        public var versionCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            promptId: String,
            promptUuid: String,
            template: Datadog.LLMObsPromptTemplate,
            version: Int64,
            author: String? = nil,
            authoringTemplate: Datadog.LLMObsPromptTemplate? = nil,
            config: JSON? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            datasets: [Datadog.LLMObsPromptDataset]? = nil,
            description: String? = nil,
            labels: [String]? = nil,
            lastSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            mlApp: String? = nil,
            mlApps: [String]? = nil,
            tags: [String]? = nil,
            userVersion: String? = nil,
            versionCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.promptId = promptId
            self.promptUuid = promptUuid
            self.template = template
            self.version = version
            self.author = author
            self.authoringTemplate = authoringTemplate
            self.config = config
            self.createdAt = createdAt
            self.datasets = datasets
            self.description = description
            self.labels = labels
            self.lastSeenAt = lastSeenAt
            self.mlApp = mlApp
            self.mlApps = mlApps
            self.tags = tags
            self.userVersion = userVersion
            self.versionCreatedAt = versionCreatedAt
        }
    }
}
