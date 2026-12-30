public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDeleteAnnotationsDataAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var annotationIds: [String]
        public var errors: [Datadog.LLMObsDeleteAnnotationError]

        public init(annotationIds: [String], errors: [Datadog.LLMObsDeleteAnnotationError]) {
            self.annotationIds = annotationIds
            self.errors = errors
        }
    }
}
