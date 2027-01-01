public import Coder
public import Datadog_Calls_1
public import Datadog_Calls_3
import Datadog_Contracts_13
public import Datadog_Types_21
public import IETF_RFC_9562

extension Datadog.Path.V2.Wif.Oidc {
    public struct PersonaMappingStep: Sendable {
        package let contract: DatadogContracts.API
        package let personaMappingId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Datadog.Path.V2.Wif.Oidc {
    public func personaMapping(_ personaMappingId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Datadog.Path.V2.Wif.Oidc.PersonaMappingStep {
        .init(contract: contract, personaMappingId: personaMappingId)
    }
}

extension Datadog.Path.V2.Wif.Oidc.PersonaMappingStep {
    public func get() async throws(Datadog.Failure) -> Datadog.OIDCCloudAuthPersonaMappingResponse { try await self.contract.v2.wif.oidc.personaMapping.get(personaMappingId: self.personaMappingId) }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.wif.oidc.personaMapping.delete(personaMappingId: self.personaMappingId) }
}
