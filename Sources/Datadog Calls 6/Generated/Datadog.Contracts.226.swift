public import Datadog_Calls_1
import Datadog_Contracts_22
public import Datadog_Types_15

extension Datadog.Path.V1 {
    public struct Event: Sendable {
        package let contract: DatadogContracts.API
        package let eventId: Int64
    }
}

extension Datadog.Path.V1 {
    public func event(_ eventId: Int64) -> Datadog.Path.V1.Event { .init(contract: contract, eventId: eventId) }
}

extension Datadog.Path.V1.Event {
    public func get() async throws(Datadog.Failure) -> Datadog.V1EventResponse { try await self.contract.v1.events.get(eventId: self.eventId) }
}
