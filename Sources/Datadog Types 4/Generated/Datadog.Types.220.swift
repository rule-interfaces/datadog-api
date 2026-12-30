public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDeleteAnnotationError: Hashable, Sendable, JSON.Coded {
        public var annotationId: String
        public var error: String

        public init(annotationId: String, error: String) {
            self.annotationId = annotationId
            self.error = error
        }
    }
}
