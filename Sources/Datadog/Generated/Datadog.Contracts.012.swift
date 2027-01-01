public import Coder
public import Datadog_Calls_1
public import Datadog_Calls_3
import Datadog_Contracts_13
public import Datadog_Types_21
public import IETF_RFC_9562

extension Datadog.Path.V2.Wif.Oidc {
    public struct IntakeMappingStep: Sendable {
        package let contract: DatadogContracts.API
        package let intakeMappingId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Wif.Oidc {
    public func intakeMapping(_ intakeMappingId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Wif.Oidc.IntakeMappingStep { .init(contract: contract, intakeMappingId: intakeMappingId) }
}

extension Datadog.Path.V2.Wif.Oidc.IntakeMappingStep {
    public func get() async throws(Datadog.Failure) -> Datadog.OIDCCloudAuthIntakeMappingResponse { try await self.contract.v2.wif.oidc.intakeMapping.get(intakeMappingId: self.intakeMappingId) }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.wif.oidc.intakeMapping.delete(intakeMappingId: self.intakeMappingId) }
}
