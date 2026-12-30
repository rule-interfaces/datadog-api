public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_8
public import Datadog_Types_11
public import Datadog_Types_16
public import Datadog_Types_24
public import IETF_RFC_9562

extension Datadog.Path.V2.Experiments {
    public struct Bandit: Sendable {
        package let contract: DatadogContracts.API
        package let banditId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Experiments {
    public func bandit(_ banditId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Experiments.Bandit { .init(contract: contract, banditId: banditId) }
}

extension Datadog.Path.V2.Experiments.Bandit {
    public func get() async throws(Datadog.Failure) -> Datadog.ExperimentsBanditV2DTO { try await self.contract.v2.experiments.bandits.get(banditId: self.banditId) }

    public func update(data: Datadog.ExperimentsPatchBanditV2RequestData) async throws(Datadog.Failure) -> Datadog.ExperimentsBanditV2DTO {
        try await self.contract.v2.experiments.bandits.update(banditId: self.banditId, DatadogContracts8.V2.Experiments.Bandits.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.experiments.bandits.delete(banditId: self.banditId) }

    public func pause() async throws(Datadog.Failure) { try await self.contract.v2.experiments.bandits.pause(banditId: self.banditId) }

    public func refresh(fullRefresh: Bool? = nil) async throws(Datadog.Failure) -> Datadog.ExperimentsBanditRefreshV2DTO {
        try await self.contract.v2.experiments.bandits.refresh(banditId: self.banditId, DatadogContracts8.V2.Experiments.Bandits.Request.RefreshQuery(fullRefresh: fullRefresh))
    }

    public func resume() async throws(Datadog.Failure) { try await self.contract.v2.experiments.bandits.resume(banditId: self.banditId) }

    public func start() async throws(Datadog.Failure) { try await self.contract.v2.experiments.bandits.start(banditId: self.banditId) }

    public func stop(data: Datadog.ExperimentsStopBanditV2RequestData) async throws(Datadog.Failure) {
        try await self.contract.v2.experiments.bandits.stop(banditId: self.banditId, DatadogContracts8.V2.Experiments.Bandits.Request.Stop(data: data))
    }
}
