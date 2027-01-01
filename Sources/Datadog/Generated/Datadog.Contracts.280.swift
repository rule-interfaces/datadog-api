public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_10
public import Form

extension Datadog.Path.V1.Monitor {
    public struct CanDelete: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Monitor {
    public var canDelete: Datadog.Path.V1.Monitor.CanDelete { .init(contract: contract) }
}

extension Datadog.Path.V1.Monitor.CanDelete {
    public func get(monitorIds: Datadog.Joined<Int64>) async throws(Datadog.Failure) -> Datadog.CheckCanDeleteMonitorResponse {
        try await self.contract.v1.monitor.canDelete.get(DatadogContracts14.V1.Monitor.CanDelete.Request.GetQuery(monitorIds: monitorIds))
    }
}
