public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_21
public import Datadog_Types_23

extension Datadog.Path.V2.LlmObs.V1 {
    public struct AnnotationQueues: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.LlmObs.V1 {
    public var annotationQueues: Datadog.Path.V2.LlmObs.V1.AnnotationQueues { .init(contract: contract) }
}

extension Datadog.Path.V2.LlmObs.V1.AnnotationQueues {
    public func list(projectId: String? = nil, queueIds: [String]? = nil) async throws(Datadog.Failure) -> Datadog.LLMObsAnnotationQueuesResponse {
        try await self.contract.v2.llmObs.v1.annotationQueues.list(DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Request.ListQuery(projectId: projectId, queueIds: queueIds))
    }

    public func create(data: Datadog.LLMObsAnnotationQueueDataRequest) async throws(Datadog.Failure) -> Datadog.LLMObsAnnotationQueueResponse {
        try await self.contract.v2.llmObs.v1.annotationQueues.create(DatadogContracts13.V2.LlmObs.V1.AnnotationQueues.Request.Create(data: data))
    }
}
