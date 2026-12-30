import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Annotation: Hashable, Sendable, JSON.Coded {
        public var display: Datadog.AnnotationDisplay
        public var id: String
        @Named("markdownTextAnnotation")
        public var markdownTextAnnotation: Datadog.AnnotationMarkdownTextAnnotation

        public init(display: Datadog.AnnotationDisplay, id: String, markdownTextAnnotation: Datadog.AnnotationMarkdownTextAnnotation) {
            self.display = display
            self.id = id
            self.markdownTextAnnotation = markdownTextAnnotation
        }
    }
}
