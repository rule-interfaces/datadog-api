public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_21
public import Datadog_Types_23

extension Datadog.Path.V2.LlmObs.V1 {
    public struct AnnotationQueue: Sendable {
        package let contract: DatadogContracts.API
        package let queueId: String
    }
}

extension Datadog.Path.V2.LlmObs.V1 {
    public func annotationQueue(_ queueId: String) -> Datadog.Path.V2.LlmObs.V1.AnnotationQueue { .init(contract: contract, queueId: queueId) }
}

extension Datadog.Path.V2.LlmObs.V1.AnnotationQueue {
    public func update(data: Datadog.LLMObsAnnotationQueueUpdateDataRequest) async throws(Datadog.Failure) -> Datadog.LLMObsAnnotationQueueResponse {
        try await self.contract.v2.llmObs.v1.annotationQueues.update(queueId: self.queueId, DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.llmObs.v1.annotationQueues.delete(queueId: self.queueId) }
}
