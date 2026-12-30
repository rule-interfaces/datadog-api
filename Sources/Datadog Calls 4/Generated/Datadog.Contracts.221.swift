public import Datadog_Calls_1
import Datadog_Contracts_25
import Datadog_Contracts_3
public import Datadog_Types_14
public import Datadog_Types_23

extension Datadog.Path.V2.SecurityMonitoring.Signals.Bulk {
    public struct Assignee: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Signals.Bulk {
    public var assignee: Datadog.Path.V2.SecurityMonitoring.Signals.Bulk.Assignee { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.Signals.Bulk.Assignee {
    public func update(data: [Datadog.SecurityMonitoringSignalsBulkAssigneeUpdateData]) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringSignalsBulkTriageUpdateResponse {
        try await self.contract.v2.securityMonitoring.signals.bulk.assignee.update(DatadogContracts3.V2.SecurityMonitoring.Signals.Bulk.Assignee.Request.Update(data: data))
    }
}
