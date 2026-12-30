public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsAnnotationsDataAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var annotations: [Datadog.LLMObsUpsertAnnotationItem]

        public init(annotations: [Datadog.LLMObsUpsertAnnotationItem]) {
            self.annotations = annotations
        }
    }
}
