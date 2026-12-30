public import Datadog_Calls_1
import Datadog_Contracts_25
import Datadog_Contracts_3
public import Datadog_Types_19
public import Datadog_Types_23

extension Datadog.Path.V2.SecurityMonitoring.Signals.Bulk {
    public struct Update: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Signals.Bulk {
    public var update: Datadog.Path.V2.SecurityMonitoring.Signals.Bulk.Update { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.Signals.Bulk.Update {
    public func update(data: [Datadog.SecurityMonitoringSignalsBulkUpdateData]) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringSignalsBulkTriageUpdateResponse {
        try await self.contract.v2.securityMonitoring.signals.bulk.update.update(DatadogContracts3.V2.SecurityMonitoring.Signals.Bulk.Update.Request.Update(data: data))
    }
}
