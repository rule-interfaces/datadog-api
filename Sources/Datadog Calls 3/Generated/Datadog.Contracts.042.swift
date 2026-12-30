public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_21
public import Datadog_Types_23

extension Datadog.Path.V2.LlmObs.V1.AnnotationQueue {
    public struct LabelSchema: Sendable {
        package let contract: DatadogContracts.API
        package let queueId: String
    }
}

extension Datadog.Path.V2.LlmObs.V1.AnnotationQueue {
    public var labelSchema: Datadog.Path.V2.LlmObs.V1.AnnotationQueue.LabelSchema { .init(contract: contract, queueId: queueId) }
}

extension Datadog.Path.V2.LlmObs.V1.AnnotationQueue.LabelSchema {
    public func get() async throws(Datadog.Failure) -> Datadog.LLMObsAnnotationQueueLabelSchemaResponse {
        try await self.contract.v2.llmObs.v1.annotationQueues.labelSchema.get(queueId: self.queueId)
    }

    public func replace(data: Datadog.LLMObsAnnotationQueueLabelSchemaUpdateData) async throws(Datadog.Failure) -> Datadog.LLMObsAnnotationQueueLabelSchemaResponse {
        try await self.contract.v2.llmObs.v1.annotationQueues.labelSchema.replace(queueId: self.queueId, DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.LabelSchema.Request.Replace(data: data))
    }
}
