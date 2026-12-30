public import Datadog_Calls_1
import Datadog_Contracts_13

extension Datadog.Path.V2.LlmObs.V1.AnnotationQueue {
    public struct AnnotatedInteraction: Sendable {
        package let contract: DatadogContracts.API
        package let queueId: String
        package let interactionId: String
    }
}

extension Datadog.Path.V2.LlmObs.V1.AnnotationQueue {
    public func annotatedInteraction(_ interactionId: String) -> Datadog.Path.V2.LlmObs.V1.AnnotationQueue.AnnotatedInteraction {
        .init(contract: contract, queueId: queueId, interactionId: interactionId)
    }
}

extension Datadog.Path.V2.LlmObs.V1.AnnotationQueue.AnnotatedInteraction {
    public func get(limit: Int32? = nil, cursor: String? = nil) async throws(Datadog.Failure) -> Datadog.LLMObsAnnotatedInteractionResponse {
        try await self.contract.v2.llmObs.v1.annotationQueues.annotatedInteractions.get(
            queueId: self.queueId,
            interactionId: self.interactionId,
            DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.AnnotatedInteractions.Request.GetQueueIdInteractionIdQuery(limit: limit, cursor: cursor)
        )
    }
}
