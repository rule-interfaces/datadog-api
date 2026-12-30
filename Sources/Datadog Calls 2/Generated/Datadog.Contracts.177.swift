public import Datadog_Calls_1

extension Datadog.Path.V2.Integration {
    public struct Aws: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration {
    public var aws: Datadog.Path.V2.Integration.Aws { .init(contract: contract) }
}
