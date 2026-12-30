public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_8
public import Datadog_Types_20
public import IETF_RFC_3339
public import IETF_RFC_9562

extension Datadog.Path.V2.Experiments.Bandit {
    public struct TrafficSummary: Sendable {
        package let contract: DatadogContracts.API
        package let banditId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Experiments.Bandit {
    public var trafficSummary: Datadog.Path.V2.Experiments.Bandit.TrafficSummary { .init(contract: contract, banditId: banditId) }
}

extension Datadog.Path.V2.Experiments.Bandit.TrafficSummary {
    public func get(
        filterFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        filterTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Datadog.Failure) -> Datadog.ExperimentsBanditTrafficSummaryV2DTO {
        try await self.contract.v2.experiments.bandits.trafficSummary.get(
            banditId: self.banditId,
            DatadogContracts8.V2.Experiments.Bandits.TrafficSummary.Request.GetQuery(filterFrom: filterFrom, filterTo: filterTo)
        )
    }
}
