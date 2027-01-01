public import Coder
import Datadog_Contracts_3
public import Datadog_Types
public import Datadog_Types_23
public import IETF_RFC_3339
public import IETF_RFC_9562

extension Datadog.Path.V2.Experiments.Bandit {
    public struct Results: Sendable {
        package let contract: DatadogContracts.API
        package let banditId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Experiments.Bandit {
    public var results: Datadog.Path.V2.Experiments.Bandit.Results { .init(contract: contract, banditId: banditId) }
}

extension Datadog.Path.V2.Experiments.Bandit.Results {
    public func get(
        filterFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        filterTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Datadog.Failure) -> Datadog.ExperimentsBanditResultsV2DTO {
        try await self.contract.v2.experiments.bandits.results.get(
            banditId: self.banditId,
            DatadogContracts3.V2.Experiments.Bandits.Results.Request.GetQuery(filterFrom: filterFrom, filterTo: filterTo)
        )
    }
}
