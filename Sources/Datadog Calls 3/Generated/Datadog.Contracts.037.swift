public import Datadog_Calls_1
import Datadog_Contracts_13

extension Datadog.Path.V2.LlmObs.V1.AnnotationQueue {
    public struct AnnotatedInteractions: Sendable {
        package let contract: DatadogContracts.API
        package let queueId: String
    }
}

extension Datadog.Path.V2.LlmObs.V1.AnnotationQueue {
    public var annotatedInteractions: Datadog.Path.V2.LlmObs.V1.AnnotationQueue.AnnotatedInteractions { .init(contract: contract, queueId: queueId) }
}

extension Datadog.Path.V2.LlmObs.V1.AnnotationQueue.AnnotatedInteractions {
    public func get() async throws(Datadog.Failure) -> Datadog.LLMObsAnnotatedInteractionsResponse {
        try await self.contract.v2.llmObs.v1.annotationQueues.annotatedInteractions.get(queueId: self.queueId)
    }
}
