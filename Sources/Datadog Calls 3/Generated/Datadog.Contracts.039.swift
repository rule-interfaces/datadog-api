public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_12
public import Datadog_Types_21

extension Datadog.Path.V2.LlmObs.V1.AnnotationQueue.Annotations {
    public struct Delete: Sendable {
        package let contract: DatadogContracts.API
        package let queueId: String
    }
}

extension Datadog.Path.V2.LlmObs.V1.AnnotationQueue.Annotations {
    public var delete: Datadog.Path.V2.LlmObs.V1.AnnotationQueue.Annotations.Delete { .init(contract: contract, queueId: queueId) }
}

extension Datadog.Path.V2.LlmObs.V1.AnnotationQueue.Annotations.Delete {
    public func callAsFunction(data: Datadog.LLMObsDeleteAnnotationsDataRequest) async throws(Datadog.Failure) -> Datadog.LLMObsDeleteAnnotationsResponse {
        try await self.contract.v2.llmObs.v1.annotationQueues.annotations.delete(
            queueId: self.queueId,
            DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Annotations.Delete.RequestValues.CallAsFunction(data: data)
        )
    }
}
