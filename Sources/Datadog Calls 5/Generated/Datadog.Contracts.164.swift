public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct Wif: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var wif: Datadog.Path.V2.Wif { .init(contract: contract) }
}
