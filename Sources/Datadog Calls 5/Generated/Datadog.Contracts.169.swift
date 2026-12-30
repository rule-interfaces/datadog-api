public import Datadog_Calls_1
import Datadog_Contracts_21
public import Datadog_Types_15

extension Datadog.Path.V2.Wif.Aws {
    public struct PersonaMappingStep: Sendable {
        package let contract: DatadogContracts.API
        package let personaMappingId: String
    }
}

extension Datadog.Path.V2.Wif.Aws {
    public func personaMapping(_ personaMappingId: String) -> Datadog.Path.V2.Wif.Aws.PersonaMappingStep { .init(contract: contract, personaMappingId: personaMappingId) }
}

extension Datadog.Path.V2.Wif.Aws.PersonaMappingStep {
    public func get() async throws(Datadog.Failure) -> Datadog.AWSCloudAuthPersonaMappingResponse { try await self.contract.v2.wif.aws.personaMapping.get(personaMappingId: self.personaMappingId) }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.wif.aws.personaMapping.delete(personaMappingId: self.personaMappingId) }
}
