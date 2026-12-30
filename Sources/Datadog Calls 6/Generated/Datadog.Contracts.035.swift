public import Datadog_Calls_1
import Datadog_Contracts_18
public import Datadog_Types_22
public import Datadog_Types_23

extension Datadog.Path.V2 {
    public struct SamlConfiguration: Sendable {
        package let contract: DatadogContracts.API
        package let samlConfigUuid: String
    }
}

extension Datadog.Path.V2 {
    public func samlConfiguration(_ samlConfigUuid: String) -> Datadog.Path.V2.SamlConfiguration { .init(contract: contract, samlConfigUuid: samlConfigUuid) }
}

extension Datadog.Path.V2.SamlConfiguration {
    public func get() async throws(Datadog.Failure) -> Datadog.SAMLConfigurationResponse { try await self.contract.v2.samlConfigurations.get(samlConfigUuid: self.samlConfigUuid) }

    public func update(data: Datadog.SAMLConfigurationUpdateData) async throws(Datadog.Failure) -> Datadog.SAMLConfigurationResponse {
        try await self.contract.v2.samlConfigurations.update(samlConfigUuid: self.samlConfigUuid, DatadogContracts18.V2.SamlConfigurations.Request.Update(data: data))
    }
}
