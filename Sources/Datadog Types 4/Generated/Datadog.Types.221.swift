public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsAnnotationError: Hashable, Sendable, JSON.Coded {
        public var error: String
        public var interactionId: String
        public var annotationId: String?
        public var code: String?

        public init(error: String, interactionId: String, annotationId: String? = nil, code: String? = nil) {
            self.error = error
            self.interactionId = interactionId
            self.annotationId = annotationId
            self.code = code
        }
    }
}
