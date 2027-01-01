public import Datadog_Calls_1
public import Datadog_Calls_3
import Datadog_Contracts_13
public import Datadog_Types_18
public import Datadog_Types_21

extension Datadog.Path.V2.Wif.Oidc {
    public struct PersonaMapping: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Wif.Oidc {
    public var personaMapping: Datadog.Path.V2.Wif.Oidc.PersonaMapping { .init(contract: contract) }
}

extension Datadog.Path.V2.Wif.Oidc.PersonaMapping {
    public func list() async throws(Datadog.Failure) -> Datadog.OIDCCloudAuthPersonaMappingsResponse { try await self.contract.v2.wif.oidc.personaMapping.list() }

    public func create(data: Datadog.OIDCCloudAuthPersonaMappingCreateData) async throws(Datadog.Failure) -> Datadog.OIDCCloudAuthPersonaMappingResponse {
        try await self.contract.v2.wif.oidc.personaMapping.create(DatadogContracts13.V2.Wif.Oidc.PersonaMapping.Request.Create(data: data))
    }
}
