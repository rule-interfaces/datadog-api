public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_8
public import Datadog_Types_20
public import Datadog_Types_23
public import IETF_RFC_9562

extension Datadog.Path.V2.Experiments {
    public struct ProtocolStep: Sendable {
        package let contract: DatadogContracts.API
        package let protocolId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Experiments {
    public func `protocol`(_ protocolId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Experiments.ProtocolStep { .init(contract: contract, protocolId: protocolId) }
}

extension Datadog.Path.V2.Experiments.ProtocolStep {
    public func get() async throws(Datadog.Failure) -> Datadog.ExperimentsPublicProtocolResponse { try await self.contract.v2.experiments.protocols.get(protocolId: self.protocolId) }

    public func replace(data: Datadog.ExperimentsReplaceExperimentProtocolRequestData, expectedUpdatedAt: String? = nil) async throws(Datadog.Failure) -> Datadog.ExperimentsPublicProtocolResponse {
        try await self.contract.v2.experiments.protocols.replace(
            protocolId: self.protocolId,
            DatadogContracts8.V2.Experiments.Protocols.Request.ReplaceQuery(expectedUpdatedAt: expectedUpdatedAt),
            DatadogContracts8.V2.Experiments.Protocols.Request.Replace(data: data)
        )
    }

    public func update(data: Datadog.ExperimentsPatchExperimentProtocolRequestData) async throws(Datadog.Failure) -> Datadog.ExperimentsPublicProtocolResponse {
        try await self.contract.v2.experiments.protocols.update(protocolId: self.protocolId, DatadogContracts8.V2.Experiments.Protocols.Request.Update(data: data))
    }

    public func delete(expectedUpdatedAt: String? = nil) async throws(Datadog.Failure) {
        try await self.contract.v2.experiments.protocols.delete(protocolId: self.protocolId, DatadogContracts8.V2.Experiments.Protocols.Request.DeleteQuery(expectedUpdatedAt: expectedUpdatedAt))
    }

    public func archive(expectedUpdatedAt: String? = nil) async throws(Datadog.Failure) -> Datadog.ExperimentsPublicProtocolResponse {
        try await self.contract.v2.experiments.protocols.archive(protocolId: self.protocolId, DatadogContracts8.V2.Experiments.Protocols.Request.ArchiveQuery(expectedUpdatedAt: expectedUpdatedAt))
    }

    public func publish() async throws(Datadog.Failure) -> Datadog.ExperimentsPublicProtocolResponse { try await self.contract.v2.experiments.protocols.publish(protocolId: self.protocolId) }
}
