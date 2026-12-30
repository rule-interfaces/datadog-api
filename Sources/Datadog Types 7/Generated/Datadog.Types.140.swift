public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct SecurityAgentSituationalKnowledgeAttributes: Hashable, Sendable, JSON.Coded {
        public var authorUuid: String
        public var content: String
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var status: Datadog.SecurityAgentSituationalKnowledgeAttributes.Status
        public var tags: [String]
        public var version: Int64
        public var applicableDatasource: String?
        public var expirationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var title: String?

        public init(
            authorUuid: String,
            content: String,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: Datadog.SecurityAgentSituationalKnowledgeAttributes.Status,
            tags: [String],
            version: Int64,
            applicableDatasource: String? = nil,
            expirationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            title: String? = nil
        ) {
            self.authorUuid = authorUuid
            self.content = content
            self.modifiedAt = modifiedAt
            self.status = status
            self.tags = tags
            self.version = version
            self.applicableDatasource = applicableDatasource
            self.expirationTime = expirationTime
            self.title = title
        }
    }
}

extension Datadog.SecurityAgentSituationalKnowledgeAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension Datadog.SecurityAgentSituationalKnowledgeAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}
