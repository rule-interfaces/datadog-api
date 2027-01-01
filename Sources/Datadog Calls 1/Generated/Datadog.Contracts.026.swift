public import Datadog_Types

extension Datadog.Path.V2 {
    public struct Agenthealth: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var agenthealth: Datadog.Path.V2.Agenthealth { .init(contract: contract) }
}

extension Datadog.Path.V2.Agenthealth {
    public struct Hosts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Agenthealth {
    public var hosts: Datadog.Path.V2.Agenthealth.Hosts { .init(contract: contract) }
}
