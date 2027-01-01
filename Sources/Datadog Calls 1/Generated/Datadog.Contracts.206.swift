public import Datadog_Types

extension Datadog.Path.V2.Csm.Onboarding {
    public struct CoverageAnalysis: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Csm.Onboarding {
    public var coverageAnalysis: Datadog.Path.V2.Csm.Onboarding.CoverageAnalysis { .init(contract: contract) }
}
