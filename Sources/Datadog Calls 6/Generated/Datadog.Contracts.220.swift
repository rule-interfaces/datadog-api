public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_24
public import Datadog_Types_19
public import IETF_RFC_3339

extension Datadog.Path.V1.Usage {
    public struct TopAvgMetrics: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Usage {
    public var topAvgMetrics: Datadog.Path.V1.Usage.TopAvgMetrics { .init(contract: contract) }
}

extension Datadog.Path.V1.Usage.TopAvgMetrics {
    public func get(
        month: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        day: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        names: [String]? = nil,
        limit: Int32? = nil,
        nextRecordId: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.UsageTopAvgMetricsResponse {
        try await self.contract.v1.usage.topAvgMetrics.get(DatadogContracts24.V1.Usage.TopAvgMetrics.Request.GetQuery(month: month, day: day, names: names, limit: limit, nextRecordId: nextRecordId))
    }
}
