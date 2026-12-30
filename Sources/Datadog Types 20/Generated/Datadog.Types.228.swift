public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AIGuardMessage: Hashable, Sendable, JSON.Coded {
        public var role: Datadog.AIGuardMessage.Role
        public var content: Datadog.AIGuardMessageContent?
        public var toolCallId: String?
        public var toolCalls: [Datadog.AIGuardToolCall]?

        public init(role: Datadog.AIGuardMessage.Role, content: Datadog.AIGuardMessageContent? = nil, toolCallId: String? = nil, toolCalls: [Datadog.AIGuardToolCall]? = nil) {
            self.role = role
            self.content = content
            self.toolCallId = toolCallId
            self.toolCalls = toolCalls
        }
    }
}

extension Datadog.AIGuardMessage.Role {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "assistant": .assistant
            case "system": .system
            case "developer": .developer
            case "tool": .tool
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .assistant: "assistant"
        case .system: "system"
        case .developer: "developer"
        case .tool: "tool"
        case .other(let value): value
        }
    }
}

extension Datadog.AIGuardMessage {
    public enum Role: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case assistant
        case system
        case developer
        case tool
        case other(String)
    }
}
