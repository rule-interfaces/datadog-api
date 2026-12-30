public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_12
public import Datadog_Types_18

extension Datadog.Path.V2 {
    public struct MaintenanceWindows: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var maintenanceWindows: Datadog.Path.V2.MaintenanceWindows { .init(contract: contract) }
}

extension Datadog.Path.V2.MaintenanceWindows {
    public func list() async throws(Datadog.Failure) -> Datadog.MaintenanceWindowsResponse { try await self.contract.v2.maintenanceWindows.list() }

    public func create(data: Datadog.MaintenanceWindowCreate) async throws(Datadog.Failure) -> Datadog.MaintenanceWindowResponse {
        try await self.contract.v2.maintenanceWindows.create(DatadogContracts14.V2.MaintenanceWindows.Request.Create(data: data))
    }
}
