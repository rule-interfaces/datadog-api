public import Datadog_Calls_1

extension Datadog.Path.V2.SecurityMonitoring {
    public struct Event: Sendable {
        package let contract: DatadogContracts.API
        package let eventId: String
    }
}

extension Datadog.Path.V2.SecurityMonitoring {
    public func event(_ eventId: String) -> Datadog.Path.V2.SecurityMonitoring.Event { .init(contract: contract, eventId: eventId) }
}
