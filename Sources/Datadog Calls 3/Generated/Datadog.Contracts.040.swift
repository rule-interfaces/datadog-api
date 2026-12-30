public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_24

extension Datadog.Path.V2.LlmObs.V1.AnnotationQueue {
    public struct Interactions: Sendable {
        package let contract: DatadogContracts.API
        package let queueId: String
    }
}

extension Datadog.Path.V2.LlmObs.V1.AnnotationQueue {
    public var interactions: Datadog.Path.V2.LlmObs.V1.AnnotationQueue.Interactions { .init(contract: contract, queueId: queueId) }
}

extension Datadog.Path.V2.LlmObs.V1.AnnotationQueue.Interactions {
    public func callAsFunction(data: Datadog.LLMObsAnnotationQueueInteractionsDataRequest) async throws(Datadog.Failure) -> Datadog.LLMObsAnnotationQueueInteractionsResponse {
        try await self.contract.v2.llmObs.v1.annotationQueues.interactions(
            queueId: self.queueId,
            DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Interactions.RequestValues.CallAsFunction(data: data)
        )
    }
}
