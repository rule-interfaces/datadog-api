public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_8
public import Datadog_Types_17
public import Datadog_Types_20
public import IETF_RFC_9562

extension Datadog.Path.V2.Experiments.Holdout {
    public struct AnalysisPlan: Sendable {
        package let contract: DatadogContracts.API
        package let holdoutId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Experiments.Holdout {
    public var analysisPlan: Datadog.Path.V2.Experiments.Holdout.AnalysisPlan { .init(contract: contract, holdoutId: holdoutId) }
}

extension Datadog.Path.V2.Experiments.Holdout.AnalysisPlan {
    public func get() async throws(Datadog.Failure) -> Datadog.ExperimentsHoldoutAnalysisPlanV2Response { try await self.contract.v2.experiments.holdouts.analysisPlan.get(holdoutId: self.holdoutId) }

    public func update(data: Datadog.ExperimentsHoldoutAnalysisPlanV2RequestData) async throws(Datadog.Failure) -> Datadog.ExperimentsHoldoutAnalysisPlanV2MutationResponse {
        try await self.contract.v2.experiments.holdouts.analysisPlan.update(holdoutId: self.holdoutId, DatadogContracts8.V2.Experiments.Holdouts.AnalysisPlan.Request.Update(data: data))
    }
}
