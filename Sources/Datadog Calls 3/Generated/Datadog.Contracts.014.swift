public import Datadog_Calls_1
import Datadog_Contracts_13

extension Datadog.Path.V2.LlmObs.V1.Evaluators {
    public struct Eval: Sendable {
        package let contract: DatadogContracts.API
        package let evalName: String
    }
}

extension Datadog.Path.V2.LlmObs.V1.Evaluators {
    public func eval(_ evalName: String) -> Datadog.Path.V2.LlmObs.V1.Evaluators.Eval { .init(contract: contract, evalName: evalName) }
}

extension Datadog.Path.V2.LlmObs.V1.Evaluators.Eval {
    public func get() async throws(Datadog.Failure) -> Datadog.LLMObsCustomEvalConfigResponse { try await self.contract.v2.llmObs.v1.evaluators.custom.get(evalName: self.evalName) }

    public func replace(data: Datadog.LLMObsCustomEvalConfigUpdateData) async throws(Datadog.Failure) {
        try await self.contract.v2.llmObs.v1.evaluators.custom.replace(evalName: self.evalName, DatadogContracts13.V2.LlmObs.V1.Evaluators.Custom.Request.Replace(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.llmObs.v1.evaluators.custom.delete(evalName: self.evalName) }
}
