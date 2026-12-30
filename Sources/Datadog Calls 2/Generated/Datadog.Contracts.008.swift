public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_8
public import Datadog_Types_16
public import IETF_RFC_9562

extension Datadog.Path.V2.Experiments.Holdout {
    public struct Experiments: Sendable {
        package let contract: DatadogContracts.API
        package let holdoutId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Experiments.Holdout {
    public var experiments: Datadog.Path.V2.Experiments.Holdout.Experiments { .init(contract: contract, holdoutId: holdoutId) }
}

extension Datadog.Path.V2.Experiments.Holdout.Experiments {
    public func list(pageOffset: Int64? = nil, pageLimit: Int64? = nil) async throws(Datadog.Failure) -> Datadog.ExperimentsCoveredExperimentV2DTOArray {
        try await self.contract.v2.experiments.holdouts.experiments.list(
            holdoutId: self.holdoutId,
            DatadogContracts8.V2.Experiments.Holdouts.Experiments.Request.ListQuery(pageOffset: pageOffset, pageLimit: pageLimit)
        )
    }
}
