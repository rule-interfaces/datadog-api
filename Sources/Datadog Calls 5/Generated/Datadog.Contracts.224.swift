public import Datadog_Calls_1
import Datadog_Contracts_8

extension Datadog.Path.V2 {
    public struct Event: Sendable {
        package let contract: DatadogContracts.API
        package let eventId: String
    }
}

extension Datadog.Path.V2 {
    public func event(_ eventId: String) -> Datadog.Path.V2.Event { .init(contract: contract, eventId: eventId) }
}

extension Datadog.Path.V2.Event {
    public func get() async throws(Datadog.Failure) -> Datadog.V2EventResponse { try await self.contract.v2.events.get(eventId: self.eventId) }
}
