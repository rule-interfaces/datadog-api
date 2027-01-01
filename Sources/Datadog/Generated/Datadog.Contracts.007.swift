public import Datadog_Calls_1
public import Datadog_Calls_3
import Datadog_Contracts_13
public import Datadog_Types_21

extension Datadog.Path.V2.Wif.Github {
    public struct PersonaMappingStep: Sendable {
        package let contract: DatadogContracts.API
        package let personaMappingId: String
    }
}

extension Datadog.Path.V2.Wif.Github {
    public func personaMapping(_ personaMappingId: String) -> Datadog.Path.V2.Wif.Github.PersonaMappingStep { .init(contract: contract, personaMappingId: personaMappingId) }
}

extension Datadog.Path.V2.Wif.Github.PersonaMappingStep {
    public func get() async throws(Datadog.Failure) -> Datadog.GitHubCloudAuthPersonaMappingResponse {
        try await self.contract.v2.wif.github.personaMapping.get(personaMappingId: self.personaMappingId)
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.wif.github.personaMapping.delete(personaMappingId: self.personaMappingId) }
}
