public import Datadog_Calls_1
public import Datadog_Calls_3
import Datadog_Contracts_13
public import Datadog_Types_17
public import Datadog_Types_21

extension Datadog.Path.V2.Wif.Github {
    public struct PersonaMapping: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Wif.Github {
    public var personaMapping: Datadog.Path.V2.Wif.Github.PersonaMapping { .init(contract: contract) }
}

extension Datadog.Path.V2.Wif.Github.PersonaMapping {
    public func list() async throws(Datadog.Failure) -> Datadog.GitHubCloudAuthPersonaMappingsResponse { try await self.contract.v2.wif.github.personaMapping.list() }

    public func create(data: Datadog.GitHubCloudAuthPersonaMappingCreateData) async throws(Datadog.Failure) -> Datadog.GitHubCloudAuthPersonaMappingResponse {
        try await self.contract.v2.wif.github.personaMapping.create(DatadogContracts13.V2.Wif.Github.PersonaMapping.Request.Create(data: data))
    }
}
