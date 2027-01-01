public import Datadog_Calls_1
import Datadog_Contracts_11
public import Datadog_Types_19

extension Datadog.Path.V2.SecurityMonitoring.Signal {
    public struct Entities: Sendable {
        package let contract: DatadogContracts.API
        package let signalId: String
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Signal {
    public var entities: Datadog.Path.V2.SecurityMonitoring.Signal.Entities { .init(contract: contract, signalId: signalId) }
}

extension Datadog.Path.V2.SecurityMonitoring.Signal.Entities {
    public func get(limit: Int32? = nil) async throws(Datadog.Failure) -> Datadog.SignalEntitiesResponse {
        try await self.contract.v2.securityMonitoring.signals.entities.get(signalId: self.signalId, DatadogContracts11.V2.SecurityMonitoring.Signals.Entities.Request.GetQuery(limit: limit))
    }
}
