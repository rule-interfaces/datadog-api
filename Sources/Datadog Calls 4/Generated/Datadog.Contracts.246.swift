public import Datadog_Calls_1
import Datadog_Contracts_25
import Datadog_Contracts_3
public import Datadog_Types_19

extension Datadog.Path.V2.SecurityMonitoring {
    public struct Signal: Sendable {
        package let contract: DatadogContracts.API
        package let signalId: String
    }
}

extension Datadog.Path.V2.SecurityMonitoring {
    public func signal(_ signalId: String) -> Datadog.Path.V2.SecurityMonitoring.Signal { .init(contract: contract, signalId: signalId) }
}

extension Datadog.Path.V2.SecurityMonitoring.Signal {
    public func get() async throws(Datadog.Failure) -> Datadog.SecurityMonitoringSignalResponse { try await self.contract.v2.securityMonitoring.signals.get(signalId: self.signalId) }
}
