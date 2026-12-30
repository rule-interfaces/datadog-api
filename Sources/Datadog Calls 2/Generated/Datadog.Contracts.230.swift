public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_13
public import Datadog_Types_18

extension Datadog.Path.V2.Integration.Opsgenie {
    public struct IntegrationService: Sendable {
        package let contract: DatadogContracts.API
        package let integrationServiceId: String
    }
}

extension Datadog.Path.V2.Integration.Opsgenie {
    public func integrationService(_ integrationServiceId: String) -> Datadog.Path.V2.Integration.Opsgenie.IntegrationService { .init(contract: contract, integrationServiceId: integrationServiceId) }
}

extension Datadog.Path.V2.Integration.Opsgenie.IntegrationService {
    public func get() async throws(Datadog.Failure) -> Datadog.OpsgenieServiceResponse {
        try await self.contract.v2.integration.opsgenie.services.get(integrationServiceId: self.integrationServiceId)
    }

    public func update(data: Datadog.OpsgenieServiceUpdateData) async throws(Datadog.Failure) -> Datadog.OpsgenieServiceResponse {
        try await self.contract.v2.integration.opsgenie.services.update(integrationServiceId: self.integrationServiceId, DatadogContracts12.V2.Integration.Opsgenie.Services.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.integration.opsgenie.services.delete(integrationServiceId: self.integrationServiceId) }
}
