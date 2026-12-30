public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_8
public import Datadog_Types_20
public import IETF_RFC_3339
public import IETF_RFC_9562

extension Datadog.Path.V2.Experiments.Bandit {
    public struct Policies: Sendable {
        package let contract: DatadogContracts.API
        package let banditId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Experiments.Bandit {
    public var policies: Datadog.Path.V2.Experiments.Bandit.Policies { .init(contract: contract, banditId: banditId) }
}

extension Datadog.Path.V2.Experiments.Bandit.Policies {
    public func list(
        filterFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        filterTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        pageOffset: Int64? = nil,
        pageLimit: Int64? = nil,
        sort: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.ExperimentsBanditPolicyHistoryV2DTOArray {
        try await self.contract.v2.experiments.bandits.policies.list(
            banditId: self.banditId,
            DatadogContracts8.V2.Experiments.Bandits.Policies.Request.ListQuery(filterFrom: filterFrom, filterTo: filterTo, pageOffset: pageOffset, pageLimit: pageLimit, sort: sort)
        )
    }
}
