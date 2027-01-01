public import Datadog_Calls_1
public import Datadog_Calls_3
import Datadog_Contracts_13
public import Datadog_Types_15
public import Datadog_Types_19

extension Datadog.Path.V2.Wif.Terraform {
    public struct PersonaMapping: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Wif.Terraform {
    public var personaMapping: Datadog.Path.V2.Wif.Terraform.PersonaMapping { .init(contract: contract) }
}

extension Datadog.Path.V2.Wif.Terraform.PersonaMapping {
    public func list() async throws(Datadog.Failure) -> Datadog.TerraformCloudAuthPersonaMappingsResponse { try await self.contract.v2.wif.terraform.personaMapping.list() }

    public func create(data: Datadog.TerraformCloudAuthPersonaMappingCreateData) async throws(Datadog.Failure) -> Datadog.TerraformCloudAuthPersonaMappingResponse {
        try await self.contract.v2.wif.terraform.personaMapping.create(DatadogContracts13.V2.Wif.Terraform.PersonaMapping.Request.Create(data: data))
    }
}
