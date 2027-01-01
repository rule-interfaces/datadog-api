public import Datadog_Types

extension Datadog.Path.V2 {
    public struct Apm: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var apm: Datadog.Path.V2.Apm { .init(contract: contract) }
}

extension Datadog.Path.V2.Apm {
    public struct Config: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Apm {
    public var config: Datadog.Path.V2.Apm.Config { .init(contract: contract) }
}
