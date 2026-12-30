public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_12

extension Datadog.Path.V2.LlmObs.V1.AnnotationQueue.Interactions {
    public struct Delete: Sendable {
        package let contract: DatadogContracts.API
        package let queueId: String
    }
}

extension Datadog.Path.V2.LlmObs.V1.AnnotationQueue.Interactions {
    public var delete: Datadog.Path.V2.LlmObs.V1.AnnotationQueue.Interactions.Delete { .init(contract: contract, queueId: queueId) }
}

extension Datadog.Path.V2.LlmObs.V1.AnnotationQueue.Interactions.Delete {
    public func callAsFunction(data: Datadog.LLMObsDeleteAnnotationQueueInteractionsDataRequest) async throws(Datadog.Failure) {
        try await self.contract.v2.llmObs.v1.annotationQueues.interactions.delete(
            queueId: self.queueId,
            DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Interactions.Delete.RequestValues.CallAsFunction(data: data)
        )
    }
}
