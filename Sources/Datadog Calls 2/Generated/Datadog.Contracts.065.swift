public import Datadog_Calls_1

extension Datadog.Path.V2.Integration {
    public struct Gcp: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration {
    public var gcp: Datadog.Path.V2.Integration.Gcp { .init(contract: contract) }
}
