public import Datadog_Calls_1

extension Datadog.Path.V2.Slo {
    public struct ReportStep: Sendable {
        package let contract: DatadogContracts.API
        package let reportId: String
    }
}

extension Datadog.Path.V2.Slo {
    public func report(_ reportId: String) -> Datadog.Path.V2.Slo.ReportStep { .init(contract: contract, reportId: reportId) }
}
