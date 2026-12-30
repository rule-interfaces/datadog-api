public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentSkillAttributes: Hashable, Sendable, JSON.Coded {
        public var authorUuid: String
        public var content: String
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var status: Datadog.SecurityAgentSkillAttributes.Status
        public var tags: [String]
        public var version: Int64

        public init(
            authorUuid: String,
            content: String,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            status: Datadog.SecurityAgentSkillAttributes.Status,
            tags: [String],
            version: Int64
        ) {
            self.authorUuid = authorUuid
            self.content = content
            self.modifiedAt = modifiedAt
            self.name = name
            self.status = status
            self.tags = tags
            self.version = version
        }
    }
}

extension Datadog.SecurityAgentSkillAttributes.Status {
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

extension Datadog.SecurityAgentSkillAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}
