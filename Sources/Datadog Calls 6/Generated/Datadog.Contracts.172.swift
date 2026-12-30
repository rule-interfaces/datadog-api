public import Datadog_Calls_1
import Datadog_Contracts_23
public import Datadog_Types_8

extension Datadog.Path.V1.SecurityAnalytics.Signal {
    public struct AddToIncident: Sendable {
        package let contract: DatadogContracts.API
        package let signalId: String
    }
}

extension Datadog.Path.V1.SecurityAnalytics.Signal {
    public var addToIncident: Datadog.Path.V1.SecurityAnalytics.Signal.AddToIncident { .init(contract: contract, signalId: signalId) }
}

extension Datadog.Path.V1.SecurityAnalytics.Signal.AddToIncident {
    public func update(incidentId: Int64, addToSignalTimeline: Bool? = nil, version: Int64? = nil) async throws(Datadog.Failure) -> Datadog.SuccessfulSignalUpdateResponse {
        try await self.contract.v1.securityAnalytics.signals.addToIncident.update(
            signalId: self.signalId,
            DatadogContracts23.V1.SecurityAnalytics.Signals.AddToIncident.Request.Update(incidentId: incidentId, addToSignalTimeline: addToSignalTimeline, version: version)
        )
    }
}
