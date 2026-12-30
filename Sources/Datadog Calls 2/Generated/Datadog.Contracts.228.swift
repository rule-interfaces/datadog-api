public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_13
public import Datadog_Types_18

extension Datadog.Path.V2.Integration.Opsgenie {
    public struct Services: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration.Opsgenie {
    public var services: Datadog.Path.V2.Integration.Opsgenie.Services { .init(contract: contract) }
}

extension Datadog.Path.V2.Integration.Opsgenie.Services {
    public func list() async throws(Datadog.Failure) -> Datadog.OpsgenieServicesResponse { try await self.contract.v2.integration.opsgenie.services.list() }

    public func create(data: Datadog.OpsgenieServiceCreateData) async throws(Datadog.Failure) -> Datadog.OpsgenieServiceResponse {
        try await self.contract.v2.integration.opsgenie.services.create(DatadogContracts12.V2.Integration.Opsgenie.Services.Request.Create(data: data))
    }
}
