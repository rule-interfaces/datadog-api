public import Datadog_Calls_1

extension Datadog.Path.V2.Integration {
    public struct Opsgenie: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration {
    public var opsgenie: Datadog.Path.V2.Integration.Opsgenie { .init(contract: contract) }
}
