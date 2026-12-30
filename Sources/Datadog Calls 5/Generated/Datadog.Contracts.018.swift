public import Datadog_Calls_1
import Datadog_Contracts_19

extension Datadog.Path.V2.Slo.ReportStep {
    public struct Download: Sendable {
        package let contract: DatadogContracts.API
        package let reportId: String
    }
}

extension Datadog.Path.V2.Slo.ReportStep {
    public var download: Datadog.Path.V2.Slo.ReportStep.Download { .init(contract: contract, reportId: reportId) }
}

extension Datadog.Path.V2.Slo.ReportStep.Download {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func callAsFunction() async throws(Datadog.Failure) -> String { try await self.contract.v2.slo.report.download(reportId: self.reportId) }
}
