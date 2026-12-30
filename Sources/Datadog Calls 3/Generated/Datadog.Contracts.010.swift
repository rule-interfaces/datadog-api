public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_24

extension Datadog.Path.V2.LlmObs.V1 {
    public struct AnnotatedInteractions: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.LlmObs.V1 {
    public var annotatedInteractions: Datadog.Path.V2.LlmObs.V1.AnnotatedInteractions { .init(contract: contract) }
}

extension Datadog.Path.V2.LlmObs.V1.AnnotatedInteractions {
    public func get(contentIds: [String], offset: Int32? = nil, limit: Int32? = nil) async throws(Datadog.Failure) -> Datadog.LLMObsAnnotatedInteractionsByTraceResponse {
        try await self.contract.v2.llmObs.v1.annotatedInteractions.get(DatadogContracts13.V2.LlmObs.V1.AnnotatedInteractions.Request.GetQuery(contentIds: contentIds, offset: offset, limit: limit))
    }
}
