public import Datadog_Calls_1
import Datadog_Contracts_19
public import Datadog_Types_19
public import Datadog_Types_7

extension Datadog.Path.V2.SiemHistoricalDetections.Histsignals {
    public struct Search: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SiemHistoricalDetections.Histsignals {
    public var search: Datadog.Path.V2.SiemHistoricalDetections.Histsignals.Search { .init(contract: contract) }
}

extension Datadog.Path.V2.SiemHistoricalDetections.Histsignals.Search {
    public func callAsFunction(
        filter: Datadog.SecurityMonitoringSignalListRequestFilter? = nil,
        page: Datadog.SecurityMonitoringSignalListRequestPage? = nil,
        sort: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringSignalsListResponse {
        try await self.contract.v2.siemHistoricalDetections.histsignals.search(
            DatadogContracts19.V2.SiemHistoricalDetections.Histsignals.Search.RequestValues.CallAsFunction(filter: filter, page: page, sort: sort)
        )
    }
}
