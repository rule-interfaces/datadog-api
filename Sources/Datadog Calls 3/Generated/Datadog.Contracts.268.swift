public import Datadog_Calls_1
import Datadog_Contracts_12

extension Datadog.Path.V2.SiemHistoricalDetections.Job {
    public struct Cancel: Sendable {
        package let contract: DatadogContracts.API
        package let jobId: String
    }
}

extension Datadog.Path.V2.SiemHistoricalDetections.Job {
    public var cancel: Datadog.Path.V2.SiemHistoricalDetections.Job.Cancel { .init(contract: contract, jobId: jobId) }
}

extension Datadog.Path.V2.SiemHistoricalDetections.Job.Cancel {
    public func update() async throws(Datadog.Failure) { try await self.contract.v2.siemHistoricalDetections.jobs.cancel.update(jobId: self.jobId) }
}
