public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_14

extension Datadog.Path.V2.Slo {
    public struct Report: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Slo {
    public var report: Datadog.Path.V2.Slo.Report { .init(contract: contract) }
}

extension Datadog.Path.V2.Slo.Report {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(data: Datadog.SloReportCreateRequestData) async throws(Datadog.Failure) -> Datadog.SLOReportPostResponse {
        try await self.contract.v2.slo.report.create(DatadogContracts12.V2.Slo.Report.Request.Create(data: data))
    }
}
