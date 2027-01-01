public import Datadog_Calls_1
import Datadog_Contracts_12
public import JSON

extension Datadog.Path.V2.StaticAnalysisSca.Dependencies {
    public struct Job: Sendable {
        package let contract: DatadogContracts.API
        package let jobId: String
    }
}

extension Datadog.Path.V2.StaticAnalysisSca.Dependencies {
    public func job(_ jobId: String) -> Datadog.Path.V2.StaticAnalysisSca.Dependencies.Job { .init(contract: contract, jobId: jobId) }
}

extension Datadog.Path.V2.StaticAnalysisSca.Dependencies.Job {
    public func get() async throws(Datadog.Failure) -> JSON { try await self.contract.v2.staticAnalysisSca.dependencies.scan.get(jobId: self.jobId) }
}
