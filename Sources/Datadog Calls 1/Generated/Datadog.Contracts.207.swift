import Datadog_Contracts_2
public import Datadog_Types
public import Datadog_Types_20

extension Datadog.Path.V2.Csm.Onboarding.CoverageAnalysis {
    public struct CloudAccounts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Csm.Onboarding.CoverageAnalysis {
    public var cloudAccounts: Datadog.Path.V2.Csm.Onboarding.CoverageAnalysis.CloudAccounts { .init(contract: contract) }
}

extension Datadog.Path.V2.Csm.Onboarding.CoverageAnalysis.CloudAccounts {
    public func get() async throws(Datadog.Failure) -> Datadog.CsmCloudAccountsCoverageAnalysisResponse { try await self.contract.v2.csm.onboarding.coverageAnalysis.cloudAccounts.get() }
}
