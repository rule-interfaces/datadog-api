public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_23
public import Datadog_Types_24

extension Datadog.Path.V2.LlmObs.V1.AnnotationQueue {
    public struct Annotations: Sendable {
        package let contract: DatadogContracts.API
        package let queueId: String
    }
}

extension Datadog.Path.V2.LlmObs.V1.AnnotationQueue {
    public var annotations: Datadog.Path.V2.LlmObs.V1.AnnotationQueue.Annotations { .init(contract: contract, queueId: queueId) }
}

extension Datadog.Path.V2.LlmObs.V1.AnnotationQueue.Annotations {
    public func callAsFunction(data: Datadog.LLMObsAnnotationsDataRequest) async throws(Datadog.Failure) -> Datadog.LLMObsAnnotationsResponse {
        try await self.contract.v2.llmObs.v1.annotationQueues.annotations(queueId: self.queueId, DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Annotations.RequestValues.CallAsFunction(data: data))
    }
}
