public import Datadog_Types

extension Datadog.Path.V2.Csm {
    public struct Settings: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Csm {
    public var settings: Datadog.Path.V2.Csm.Settings { .init(contract: contract) }
}
