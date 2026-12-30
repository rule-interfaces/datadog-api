public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_8
public import Datadog_Types_20
public import Datadog_Types_24
public import IETF_RFC_9562

extension Datadog.Path.V2.Experiments {
    public struct Holdout: Sendable {
        package let contract: DatadogContracts.API
        package let holdoutId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Experiments {
    public func holdout(_ holdoutId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Experiments.Holdout { .init(contract: contract, holdoutId: holdoutId) }
}

extension Datadog.Path.V2.Experiments.Holdout {
    public func get(include: String? = nil) async throws(Datadog.Failure) -> Datadog.ExperimentsHoldoutV2DTO {
        try await self.contract.v2.experiments.holdouts.get(holdoutId: self.holdoutId, DatadogContracts8.V2.Experiments.Holdouts.Request.GetQuery(include: include))
    }

    public func update(data: Datadog.ExperimentsUpdateHoldoutV2RequestData) async throws(Datadog.Failure) -> Datadog.ExperimentsHoldoutV2MutationResponse {
        try await self.contract.v2.experiments.holdouts.update(holdoutId: self.holdoutId, DatadogContracts8.V2.Experiments.Holdouts.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.experiments.holdouts.delete(holdoutId: self.holdoutId) }
}
