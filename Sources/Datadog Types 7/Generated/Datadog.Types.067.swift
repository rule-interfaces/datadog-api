public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentSituationalKnowledgeUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var status: Datadog.SecurityAgentSituationalKnowledgeUpdateAttributes.Status
        public var applicableDatasource: String?
        public var expirationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var tags: [String]?
        public var title: String?

        public init(
            content: String,
            status: Datadog.SecurityAgentSituationalKnowledgeUpdateAttributes.Status,
            applicableDatasource: String? = nil,
            expirationTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            tags: [String]? = nil,
            title: String? = nil
        ) {
            self.content = content
            self.status = status
            self.applicableDatasource = applicableDatasource
            self.expirationTime = expirationTime
            self.tags = tags
            self.title = title
        }
    }
}

extension Datadog.SecurityAgentSituationalKnowledgeUpdateAttributes.Status {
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

extension Datadog.SecurityAgentSituationalKnowledgeUpdateAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}
