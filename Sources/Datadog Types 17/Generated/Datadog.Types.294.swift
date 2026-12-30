public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDisplayBlockAnnotatedInteractionItem: Hashable, Sendable, JSON.Coded {
        public var annotations: [Datadog.LLMObsAnnotationItem]
        public var canAnnotate: Bool
        public var contentId: String
        public var displayBlock: [Datadog.LLMObsContentBlock]
        public var id: String
        public let type: Datadog.LLMObsDisplayBlockAnnotatedInteractionItem.TypeValue

        public init(annotations: [Datadog.LLMObsAnnotationItem], canAnnotate: Bool, contentId: String, displayBlock: [Datadog.LLMObsContentBlock], id: String) {
            self.annotations = annotations
            self.canAnnotate = canAnnotate
            self.contentId = contentId
            self.displayBlock = displayBlock
            self.id = id
            self.type = .displayBlock
        }

        private init(
            annotations: [Datadog.LLMObsAnnotationItem],
            canAnnotate: Bool,
            contentId: String,
            displayBlock: [Datadog.LLMObsContentBlock],
            id: String,
            type: Datadog.LLMObsDisplayBlockAnnotatedInteractionItem.TypeValue
        ) {
            self.annotations = annotations
            self.canAnnotate = canAnnotate
            self.contentId = contentId
            self.displayBlock = displayBlock
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.LLMObsDisplayBlockAnnotatedInteractionItem.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LLMObsDisplayBlockAnnotatedInteractionItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case displayBlock = "display_block"
    }
}
