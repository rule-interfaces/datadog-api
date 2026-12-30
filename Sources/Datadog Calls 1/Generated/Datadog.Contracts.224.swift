import Datadog_Contracts_6
public import Datadog_Types
public import Datadog_Types_20

extension Datadog.Path.V2.Csm.Onboarding.CoverageAnalysis {
    public struct Serverless: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Csm.Onboarding.CoverageAnalysis {
    public var serverless: Datadog.Path.V2.Csm.Onboarding.CoverageAnalysis.Serverless { .init(contract: contract) }
}

extension Datadog.Path.V2.Csm.Onboarding.CoverageAnalysis.Serverless {
    public func get() async throws(Datadog.Failure) -> Datadog.CsmServerlessCoverageAnalysisResponse { try await self.contract.v2.csm.onboarding.coverageAnalysis.serverless.get() }
}
