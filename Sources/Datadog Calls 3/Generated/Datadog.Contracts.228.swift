public import Datadog_Calls_1
import Datadog_Contracts_11
public import Datadog_Types_18

extension Datadog.Path.V2.SecurityMonitoring.Event {
    public struct MatchingSignals: Sendable {
        package let contract: DatadogContracts.API
        package let eventId: String
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Event {
    public var matchingSignals: Datadog.Path.V2.SecurityMonitoring.Event.MatchingSignals { .init(contract: contract, eventId: eventId) }
}

extension Datadog.Path.V2.SecurityMonitoring.Event.MatchingSignals {
    public func list(track: String) async throws(Datadog.Failure) -> Datadog.MatchingSignalsResponse {
        try await self.contract.v2.securityMonitoring.events.matchingSignals.list(
            eventId: self.eventId,
            DatadogContracts11.V2.SecurityMonitoring.Events.MatchingSignals.Request.ListQuery(track: track)
        )
    }
}
