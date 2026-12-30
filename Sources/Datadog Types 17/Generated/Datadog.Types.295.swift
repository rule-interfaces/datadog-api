public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDisplayBlockInteractionResponseItem: Hashable, Sendable, JSON.Coded {
        public var alreadyExisted: Bool
        public var contentId: String
        public var displayBlock: [Datadog.LLMObsContentBlock]
        public var id: String
        public let type: Datadog.LLMObsDisplayBlockInteractionResponseItem.TypeValue

        public init(alreadyExisted: Bool, contentId: String, displayBlock: [Datadog.LLMObsContentBlock], id: String) {
            self.alreadyExisted = alreadyExisted
            self.contentId = contentId
            self.displayBlock = displayBlock
            self.id = id
            self.type = .displayBlock
        }

        private init(alreadyExisted: Bool, contentId: String, displayBlock: [Datadog.LLMObsContentBlock], id: String, type: Datadog.LLMObsDisplayBlockInteractionResponseItem.TypeValue) {
            self.alreadyExisted = alreadyExisted
            self.contentId = contentId
            self.displayBlock = displayBlock
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.LLMObsDisplayBlockInteractionResponseItem.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsDisplayBlockInteractionResponseItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case displayBlock = "display_block"
    }
}
