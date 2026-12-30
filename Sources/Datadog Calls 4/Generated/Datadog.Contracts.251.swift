public import Datadog_Calls_1
import Datadog_Contracts_25
import Datadog_Contracts_3
public import Datadog_Types_14
public import Datadog_Types_22

extension Datadog.Path.V2.SecurityMonitoring.Signal {
    public struct State: Sendable {
        package let contract: DatadogContracts.API
        package let signalId: String
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Signal {
    public var state: Datadog.Path.V2.SecurityMonitoring.Signal.State { .init(contract: contract, signalId: signalId) }
}

extension Datadog.Path.V2.SecurityMonitoring.Signal.State {
    public func update(data: Datadog.SecurityMonitoringSignalStateUpdateData) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringSignalTriageUpdateResponse {
        try await self.contract.v2.securityMonitoring.signals.state.update(signalId: self.signalId, DatadogContracts3.V2.SecurityMonitoring.Signals.State.Request.Update(data: data))
    }
}
