public import Datadog_Calls_1

extension Datadog.Path.V2 {
    public struct Idp: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var idp: Datadog.Path.V2.Idp { .init(contract: contract) }
}
