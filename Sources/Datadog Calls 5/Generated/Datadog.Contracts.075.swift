public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct Stegadography: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var stegadography: Datadog.Path.V2.Stegadography { .init(contract: contract) }
}
