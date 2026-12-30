public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsAnnotationQueueInteractionsDataAttributesRequest: Hashable, Sendable, JSON.Coded {
        public var interactions: [Datadog.LLMObsAnnotationQueueInteractionItem]

        public init(interactions: [Datadog.LLMObsAnnotationQueueInteractionItem]) {
            self.interactions = interactions
        }
    }
}
