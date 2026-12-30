public import Datadog_Types_1
public import Datadog_Types_17
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsAnnotationsDataAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var annotations: [Datadog.LLMObsAnnotationItemResponse]
        public var errors: [Datadog.LLMObsAnnotationError]?

        public init(annotations: [Datadog.LLMObsAnnotationItemResponse], errors: [Datadog.LLMObsAnnotationError]? = nil) {
            self.annotations = annotations
            self.errors = errors
        }
    }
}
