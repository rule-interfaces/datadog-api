public import Datadog_Calls_1

extension Datadog.Path.V2.Ndm.Tags {
    public struct Interfaces: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Ndm.Tags {
    public var interfaces: Datadog.Path.V2.Ndm.Tags.Interfaces { .init(contract: contract) }
}
