public import Coder
public import Datadog_Types_1
public import Datadog_Types_4
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsCreatePromptResponseDataAttributes: Hashable, Sendable, JSON.Coded {
        public var createdFrom: String
        public var inRegistry: Bool
        public var numVersions: Int64
        public var promptId: String
        public var source: Datadog.LLMObsCreatePromptResponseDataAttributes.Source
        public var author: String?
        public var config: JSON?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var datasets: [Datadog.LLMObsPromptDataset]?
        public var description: String?
        public var extractedFrom: String?
        public var lastSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastVersionCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var mlApp: String?
        public var mlApps: [String]?
        public var tags: [String]?
        public var title: String?

        public init(
            createdFrom: String,
            inRegistry: Bool,
            numVersions: Int64,
            promptId: String,
            source: Datadog.LLMObsCreatePromptResponseDataAttributes.Source,
            author: String? = nil,
            config: JSON? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            datasets: [Datadog.LLMObsPromptDataset]? = nil,
            description: String? = nil,
            extractedFrom: String? = nil,
            lastSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastVersionCreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            mlApp: String? = nil,
            mlApps: [String]? = nil,
            tags: [String]? = nil,
            title: String? = nil
        ) {
            self.createdFrom = createdFrom
            self.inRegistry = inRegistry
            self.numVersions = numVersions
            self.promptId = promptId
            self.source = source
            self.author = author
            self.config = config
            self.createdAt = createdAt
            self.datasets = datasets
            self.description = description
            self.extractedFrom = extractedFrom
            self.lastSeenAt = lastSeenAt
            self.lastVersionCreatedAt = lastVersionCreatedAt
            self.mlApp = mlApp
            self.mlApps = mlApps
            self.tags = tags
            self.title = title
        }
    }
}

extension Datadog.LLMObsCreatePromptResponseDataAttributes.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "registry": .registry
            case "code": .code
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .registry: "registry"
        case .code: "code"
        case .other(let value): value
        }
    }
}

extension Datadog.LLMObsCreatePromptResponseDataAttributes {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case registry
        case code
        case other(String)
    }
}
