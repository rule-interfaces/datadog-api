public import Datadog_Types

extension Datadog.Path.V2 {
    public struct Ci: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var ci: Datadog.Path.V2.Ci { .init(contract: contract) }
}

extension Datadog.Path.V2.Ci {
    public struct Github: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Ci {
    public var github: Datadog.Path.V2.Ci.Github { .init(contract: contract) }
}
