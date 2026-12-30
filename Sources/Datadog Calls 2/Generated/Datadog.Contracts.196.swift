public import Datadog_Calls_1

extension Datadog.Path.V2.Integration {
    public struct GoogleChat: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration {
    public var googleChat: Datadog.Path.V2.Integration.GoogleChat { .init(contract: contract) }
}
