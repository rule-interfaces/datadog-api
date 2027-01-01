public import Datadog_Calls_1
import Datadog_Contracts_12

extension Datadog.Path.V2.SiemHistoricalDetections {
    public struct Job: Sendable {
        package let contract: DatadogContracts.API
        package let jobId: String
    }
}

extension Datadog.Path.V2.SiemHistoricalDetections {
    public func job(_ jobId: String) -> Datadog.Path.V2.SiemHistoricalDetections.Job { .init(contract: contract, jobId: jobId) }
}

extension Datadog.Path.V2.SiemHistoricalDetections.Job {
    public func get() async throws(Datadog.Failure) -> Datadog.HistoricalJobResponse { try await self.contract.v2.siemHistoricalDetections.jobs.get(jobId: self.jobId) }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.siemHistoricalDetections.jobs.delete(jobId: self.jobId) }
}
