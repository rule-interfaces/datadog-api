public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_10
public import Datadog_Types_16

extension Datadog.Path.V2.Idp {
    public struct EntityIntegration: Sendable {
        package let contract: DatadogContracts.API
        package let integrationId: String
    }
}

extension Datadog.Path.V2.Idp {
    public func entityIntegration(_ integrationId: String) -> Datadog.Path.V2.Idp.EntityIntegration { .init(contract: contract, integrationId: integrationId) }
}

extension Datadog.Path.V2.Idp.EntityIntegration {
    public func get() async throws(Datadog.Failure) -> Datadog.EntityIntegrationConfigResponse { try await self.contract.v2.idp.entityIntegrations.get(integrationId: self.integrationId) }

    public func replace(data: Datadog.EntityIntegrationConfigRequestData) async throws(Datadog.Failure) -> Datadog.EntityIntegrationConfigResponse {
        try await self.contract.v2.idp.entityIntegrations.replace(integrationId: self.integrationId, DatadogContracts10.V2.Idp.EntityIntegrations.Request.Replace(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.idp.entityIntegrations.delete(integrationId: self.integrationId) }
}
