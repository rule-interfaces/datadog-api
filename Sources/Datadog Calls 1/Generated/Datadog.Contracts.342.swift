public import Datadog_Types

extension Datadog.Path.V2.FeatureFlags {
    public struct Suggestions: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.FeatureFlags {
    public var suggestions: Datadog.Path.V2.FeatureFlags.Suggestions { .init(contract: contract) }
}
