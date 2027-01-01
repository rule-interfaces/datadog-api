public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct Seats: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var seats: Datadog.Path.V2.Seats { .init(contract: contract) }
}
