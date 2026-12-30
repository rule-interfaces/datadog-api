public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnnotationMarkdownTextAnnotation: Hashable, Sendable, JSON.Coded {
        public var text: String?

        public init(text: String? = nil) {
            self.text = text
        }
    }
}
