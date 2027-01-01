public import Datadog_Calls_1

extension Datadog.Path.V2.Ndm {
    public struct Tags: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Ndm {
    public var tags: Datadog.Path.V2.Ndm.Tags { .init(contract: contract) }
}
