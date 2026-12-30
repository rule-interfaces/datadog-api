public import Datadog_Calls_1
import Datadog_Contracts_25
import Datadog_Contracts_3
public import Datadog_Types_19
public import Datadog_Types_22

extension Datadog.Path.V2.SecurityMonitoring.Signal {
    public struct Assignee: Sendable {
        package let contract: DatadogContracts.API
        package let signalId: String
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Signal {
    public var assignee: Datadog.Path.V2.SecurityMonitoring.Signal.Assignee { .init(contract: contract, signalId: signalId) }
}

extension Datadog.Path.V2.SecurityMonitoring.Signal.Assignee {
    public func update(data: Datadog.SecurityMonitoringSignalAssigneeUpdateData) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringSignalTriageUpdateResponse {
        try await self.contract.v2.securityMonitoring.signals.assignee.update(signalId: self.signalId, DatadogContracts3.V2.SecurityMonitoring.Signals.Assignee.Request.Update(data: data))
    }
}
