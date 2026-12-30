public import Datadog_Calls_1
public import Datadog_Calls_3
import Datadog_Contracts_18
public import Datadog_Types_13
public import Datadog_Types_23

extension Datadog.Path.V2.Rum {
    public struct Application: Sendable {
        package let contract: DatadogContracts.API
        package let id: String
    }
}

extension Datadog.Path.V2.Rum {
    public func application(_ id: String) -> Datadog.Path.V2.Rum.Application { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.Rum.Application {
    public func get() async throws(Datadog.Failure) -> Datadog.RUMApplicationResponse { try await self.contract.v2.rum.applications.get(id: self.id) }

    public func update(data: Datadog.RUMApplicationUpdate) async throws(Datadog.Failure) -> Datadog.RUMApplicationResponse {
        try await self.contract.v2.rum.applications.update(id: self.id, DatadogContracts18.V2.Rum.Applications.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.rum.applications.delete(id: self.id) }
}
