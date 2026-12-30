public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendSlackMessageAction: Hashable, Sendable, JSON.Coded {
        public var channel: String
        public let type: Datadog.SendSlackMessageAction.TypeValue
        public var workspace: String
        public var customizableContent: Datadog.SendSlackMessageActionCustomizableContent?

        public init(channel: String, workspace: String, customizableContent: Datadog.SendSlackMessageActionCustomizableContent? = nil) {
            self.channel = channel
            self.workspace = workspace
            self.customizableContent = customizableContent
            self.type = .sendSlackMessage
        }

        private init(channel: String, type: Datadog.SendSlackMessageAction.TypeValue, workspace: String, customizableContent: Datadog.SendSlackMessageActionCustomizableContent?) {
            self.channel = channel
            self.type = type
            self.workspace = workspace
            self.customizableContent = customizableContent
        }
    }
}

extension Datadog.SendSlackMessageAction.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SendSlackMessageAction {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sendSlackMessage = "send_slack_message"
    }
}
