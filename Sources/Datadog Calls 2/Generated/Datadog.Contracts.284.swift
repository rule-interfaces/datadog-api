public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct Ndm: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var ndm: Datadog.Path.V2.Ndm { .init(contract: contract) }
}
