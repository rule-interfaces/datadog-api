public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMObsAnnotatedInteractionsByTraceDataAttributesResponse: Hashable, Sendable, JSON.Coded {
        public var annotatedInteractions: [Datadog.LLMObsAnnotatedInteractionByTraceItem]
        public var totalCount: Int32

        public init(annotatedInteractions: [Datadog.LLMObsAnnotatedInteractionByTraceItem], totalCount: Int32) {
            self.annotatedInteractions = annotatedInteractions
            self.totalCount = totalCount
        }
    }
}
