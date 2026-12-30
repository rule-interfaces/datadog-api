public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct Reporting: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var reporting: Datadog.Path.V2.Reporting { .init(contract: contract) }
}
