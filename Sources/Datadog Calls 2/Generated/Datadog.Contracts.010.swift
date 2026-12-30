public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_8
public import Datadog_Types_17
public import IETF_RFC_9562

extension Datadog.Path.V2.Experiments.Holdout.Results {
    public struct Refresh: Sendable {
        package let contract: DatadogContracts.API
        package let holdoutId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Experiments.Holdout.Results {
    public var refresh: Datadog.Path.V2.Experiments.Holdout.Results.Refresh { .init(contract: contract, holdoutId: holdoutId) }
}

extension Datadog.Path.V2.Experiments.Holdout.Results.Refresh {
    public func callAsFunction(fullRefresh: Bool? = nil) async throws(Datadog.Failure) -> Datadog.ExperimentsHoldoutResultsRefreshV2DTO {
        try await self.contract.v2.experiments.holdouts.results.refresh(
            holdoutId: self.holdoutId,
            DatadogContracts8.V2.Experiments.Holdouts.Results.Refresh.RequestValues.CallAsFunctionQuery(fullRefresh: fullRefresh)
        )
    }
}
