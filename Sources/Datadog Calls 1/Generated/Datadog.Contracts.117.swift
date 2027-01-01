public import Datadog_Types

extension Datadog.Path.V2.Ci {
    public struct Pipelines: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Ci {
    public var pipelines: Datadog.Path.V2.Ci.Pipelines { .init(contract: contract) }
}

extension Datadog.Path.V2.Ci.Pipelines {
    public struct Analytics: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Ci.Pipelines {
    public var analytics: Datadog.Path.V2.Ci.Pipelines.Analytics { .init(contract: contract) }
}
