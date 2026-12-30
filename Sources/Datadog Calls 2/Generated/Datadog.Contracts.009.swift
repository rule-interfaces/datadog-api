public import Coder
public import Datadog_Calls_1
public import Datadog_Contracts_8
public import Datadog_Types_24
public import IETF_RFC_9562

extension Datadog.Path.V2.Experiments.Holdout {
    public struct Results: Sendable {
        package let contract: DatadogContracts.API
        package let holdoutId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Experiments.Holdout {
    public var results: Datadog.Path.V2.Experiments.Holdout.Results { .init(contract: contract, holdoutId: holdoutId) }
}

extension Datadog.Path.V2.Experiments.Holdout.Results {
    public func list(phase: DatadogContracts8.V2.Experiments.Holdouts.Results.Request.ListQuery.Phase) async throws(Datadog.Failure) -> Datadog.ExperimentsHoldoutVariantResultsV2DTOArray {
        try await self.contract.v2.experiments.holdouts.results.list(holdoutId: self.holdoutId, DatadogContracts8.V2.Experiments.Holdouts.Results.Request.ListQuery(phase: phase))
    }
}
