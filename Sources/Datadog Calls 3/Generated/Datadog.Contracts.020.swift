public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_12

extension Datadog.Path.V2.LlmObs.V1.Experiments {
    public struct Delete: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.LlmObs.V1.Experiments {
    public var delete: Datadog.Path.V2.LlmObs.V1.Experiments.Delete { .init(contract: contract) }
}

extension Datadog.Path.V2.LlmObs.V1.Experiments.Delete {
    public func callAsFunction(data: Datadog.LLMObsDeleteExperimentsDataRequest) async throws(Datadog.Failure) {
        try await self.contract.v2.llmObs.v1.experiments.delete(DatadogContracts13.V2.LlmObs.V1.Experiments.Delete.RequestValues.CallAsFunction(data: data))
    }
}
