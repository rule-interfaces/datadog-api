public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_24
public import Datadog_Types_15
public import IETF_RFC_3339

extension Datadog.Path.V1.Usage {
    public struct LogsByIndex: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Usage {
    public var logsByIndex: Datadog.Path.V1.Usage.LogsByIndex { .init(contract: contract) }
}

extension Datadog.Path.V1.Usage.LogsByIndex {
    public func get(
        startHr: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        endHr: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        indexName: [String]? = nil
    ) async throws(Datadog.Failure) -> Datadog.UsageLogsByIndexResponse {
        try await self.contract.v1.usage.logsByIndex.get(DatadogContracts24.V1.Usage.LogsByIndex.Request.GetQuery(startHr: startHr, endHr: endHr, indexName: indexName))
    }
}
