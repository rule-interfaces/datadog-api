public import Datadog_Types

extension Datadog.Path.V2.FeatureFlags {
    public struct ExposureSchedules: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.FeatureFlags {
    public var exposureSchedules: Datadog.Path.V2.FeatureFlags.ExposureSchedules { .init(contract: contract) }
}
