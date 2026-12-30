public import Datadog_Calls_1

extension Datadog.Path.V2.Wif {
    public struct Aws: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Wif {
    public var aws: Datadog.Path.V2.Wif.Aws { .init(contract: contract) }
}
