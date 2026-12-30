public import Datadog_Calls_1
import Datadog_Contracts_25
import Datadog_Contracts_3
public import Datadog_Types_14
public import Datadog_Types_23

extension Datadog.Path.V2.SecurityMonitoring.Signals.Bulk {
    public struct State: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Signals.Bulk {
    public var state: Datadog.Path.V2.SecurityMonitoring.Signals.Bulk.State { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.Signals.Bulk.State {
    public func update(data: [Datadog.SecurityMonitoringSignalsBulkStateUpdateData]) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringSignalsBulkTriageUpdateResponse {
        try await self.contract.v2.securityMonitoring.signals.bulk.state.update(DatadogContracts3.V2.SecurityMonitoring.Signals.Bulk.State.Request.Update(data: data))
    }
}
