public import Datadog_Calls_1

extension Datadog.Path.V2.Security {
    public struct Signals: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security {
    public var signals: Datadog.Path.V2.Security.Signals { .init(contract: contract) }
}
