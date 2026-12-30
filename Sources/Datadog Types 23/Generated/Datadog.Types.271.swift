public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsAnnotatedInteractionsDataAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var annotatedInteractions: [Datadog.LLMObsAnnotatedInteractionItem]

        public init(annotatedInteractions: [Datadog.LLMObsAnnotatedInteractionItem]) {
            self.annotatedInteractions = annotatedInteractions
        }
    }
}
