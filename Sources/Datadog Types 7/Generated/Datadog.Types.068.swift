public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentSkillCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var content: String
        public var name: String
        public var status: Datadog.SecurityAgentSkillCreateAttributes.Status
        public var tags: [String]?

        public init(content: String, name: String, status: Datadog.SecurityAgentSkillCreateAttributes.Status, tags: [String]? = nil) {
            self.content = content
            self.name = name
            self.status = status
            self.tags = tags
        }
    }
}

extension Datadog.SecurityAgentSkillCreateAttributes.Status {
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

extension Datadog.SecurityAgentSkillCreateAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}
