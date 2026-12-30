public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_12
public import Datadog_Types_18

extension Datadog.Path.V2 {
    public struct MaintenanceWindow: Sendable {
        package let contract: DatadogContracts.API
        package let maintenanceWindowId: String
    }
}

extension Datadog.Path.V2 {
    public func maintenanceWindow(_ maintenanceWindowId: String) -> Datadog.Path.V2.MaintenanceWindow { .init(contract: contract, maintenanceWindowId: maintenanceWindowId) }
}

extension Datadog.Path.V2.MaintenanceWindow {
    public func update(data: Datadog.MaintenanceWindowUpdate) async throws(Datadog.Failure) -> Datadog.MaintenanceWindowResponse {
        try await self.contract.v2.maintenanceWindows.update(maintenanceWindowId: self.maintenanceWindowId, DatadogContracts14.V2.MaintenanceWindows.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.maintenanceWindows.delete(maintenanceWindowId: self.maintenanceWindowId) }
}
