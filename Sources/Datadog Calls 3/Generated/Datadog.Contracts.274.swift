public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_19

extension Datadog.Path.V2.Slo.ReportStep {
    public struct Status: Sendable {
        package let contract: DatadogContracts.API
        package let reportId: String
    }
}

extension Datadog.Path.V2.Slo.ReportStep {
    public var status: Datadog.Path.V2.Slo.ReportStep.Status { .init(contract: contract, reportId: reportId) }
}

extension Datadog.Path.V2.Slo.ReportStep.Status {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Datadog.Failure) -> Datadog.SLOReportStatusGetResponse { try await self.contract.v2.slo.report.status.get(reportId: self.reportId) }
}
