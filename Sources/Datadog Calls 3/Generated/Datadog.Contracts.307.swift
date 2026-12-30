public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct Rum: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var rum: Datadog.Path.V2.Rum { .init(contract: contract) }
}
