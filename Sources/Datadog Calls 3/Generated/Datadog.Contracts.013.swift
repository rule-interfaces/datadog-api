public import Datadog_Calls_1
import Datadog_Contracts_13

extension Datadog.Path.V2.LlmObs.V1.Evaluators {
    public struct Custom: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.LlmObs.V1.Evaluators {
    public var custom: Datadog.Path.V2.LlmObs.V1.Evaluators.Custom { .init(contract: contract) }
}

extension Datadog.Path.V2.LlmObs.V1.Evaluators.Custom {
    public func list() async throws(Datadog.Failure) -> Datadog.LLMObsCustomEvalConfigListResponse { try await self.contract.v2.llmObs.v1.evaluators.custom.list() }
}
