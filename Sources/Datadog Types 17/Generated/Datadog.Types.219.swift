public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsPromptSDKDataAttributes: Hashable, Sendable, JSON.Coded {
        public var chatTemplate: [Datadog.LLMObsPromptChatTemplateItem]?
        public var config: JSON?
        public var labels: [String]?
        public var promptId: String?
        public var promptVersionUuid: String?
        public var template: String?
        public var version: String?

        public init(
            chatTemplate: [Datadog.LLMObsPromptChatTemplateItem]? = nil,
            config: JSON? = nil,
            labels: [String]? = nil,
            promptId: String? = nil,
            promptVersionUuid: String? = nil,
            template: String? = nil,
            version: String? = nil
        ) {
            self.chatTemplate = chatTemplate
            self.config = config
            self.labels = labels
            self.promptId = promptId
            self.promptVersionUuid = promptVersionUuid
            self.template = template
            self.version = version
        }
    }
}
