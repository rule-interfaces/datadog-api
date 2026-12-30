public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsAnnotationQueueLabelSchemaUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var annotationSchema: Datadog.LLMObsAnnotationSchema

        public init(annotationSchema: Datadog.LLMObsAnnotationSchema) {
            self.annotationSchema = annotationSchema
        }
    }
}
