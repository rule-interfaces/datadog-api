public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDeleteAnnotationsDataAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var annotationIds: [String]

        public init(annotationIds: [String]) {
            self.annotationIds = annotationIds
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsDeleteAnnotationQueueInteractionsDataAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var interactionIds: [String]

        public init(interactionIds: [String]) {
            self.interactionIds = interactionIds
        }
    }
}
