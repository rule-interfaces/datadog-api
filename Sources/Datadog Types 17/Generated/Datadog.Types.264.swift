public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDisplayBlockInteractionItem: Hashable, Sendable, JSON.Coded {
        public var displayBlock: [Datadog.LLMObsContentBlock]
        public let type: Datadog.LLMObsDisplayBlockInteractionItem.TypeValue

        public init(displayBlock: [Datadog.LLMObsContentBlock]) {
            self.displayBlock = displayBlock
            self.type = .displayBlock
        }

        private init(displayBlock: [Datadog.LLMObsContentBlock], type: Datadog.LLMObsDisplayBlockInteractionItem.TypeValue) {
            self.displayBlock = displayBlock
            self.type = type
        }
    }
}

extension Datadog.LLMObsDisplayBlockInteractionItem.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsDisplayBlockInteractionItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case displayBlock = "display_block"
    }
}
