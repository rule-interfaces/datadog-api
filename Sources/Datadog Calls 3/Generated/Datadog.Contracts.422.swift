public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_15
public import Datadog_Types_9

extension Datadog.Path.V2.Wif.Aws {
    public struct PersonaMapping: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Wif.Aws {
    public var personaMapping: Datadog.Path.V2.Wif.Aws.PersonaMapping { .init(contract: contract) }
}

extension Datadog.Path.V2.Wif.Aws.PersonaMapping {
    public func list() async throws(Datadog.Failure) -> Datadog.AWSCloudAuthPersonaMappingsResponse { try await self.contract.v2.wif.aws.personaMapping.list() }

    public func create(data: Datadog.AWSCloudAuthPersonaMappingCreateData) async throws(Datadog.Failure) -> Datadog.AWSCloudAuthPersonaMappingResponse {
        try await self.contract.v2.wif.aws.personaMapping.create(DatadogContracts13.V2.Wif.Aws.PersonaMapping.Request.Create(data: data))
    }
}
