import Datadog_Contracts_2
public import Datadog_Types
public import Datadog_Types_20

extension Datadog.Path.V2.Csm.Onboarding.CoverageAnalysis {
    public struct HostsAndContainers: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Csm.Onboarding.CoverageAnalysis {
    public var hostsAndContainers: Datadog.Path.V2.Csm.Onboarding.CoverageAnalysis.HostsAndContainers { .init(contract: contract) }
}

extension Datadog.Path.V2.Csm.Onboarding.CoverageAnalysis.HostsAndContainers {
    public func get() async throws(Datadog.Failure) -> Datadog.CsmHostsAndContainersCoverageAnalysisResponse { try await self.contract.v2.csm.onboarding.coverageAnalysis.hostsAndContainers.get() }
}
