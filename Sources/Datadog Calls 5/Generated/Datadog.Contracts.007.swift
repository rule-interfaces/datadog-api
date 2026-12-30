public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_19
public import Datadog_Types_19
public import IETF_RFC_3339

extension Datadog.Path.V2.SiemHistoricalDetections {
    public struct Histsignals: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SiemHistoricalDetections {
    public var histsignals: Datadog.Path.V2.SiemHistoricalDetections.Histsignals { .init(contract: contract) }
}

extension Datadog.Path.V2.SiemHistoricalDetections.Histsignals {
    public func list(
        filterQuery: String? = nil,
        filterFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        filterTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sort: String? = nil,
        pageCursor: String? = nil,
        pageLimit: Int32? = nil
    ) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringSignalsListResponse {
        try await self.contract.v2.siemHistoricalDetections.histsignals.list(
            DatadogContracts19.V2.SiemHistoricalDetections.Histsignals.Request.ListQuery(
                filterQuery: filterQuery,
                filterFrom: filterFrom,
                filterTo: filterTo,
                sort: sort,
                pageCursor: pageCursor,
                pageLimit: pageLimit
            )
        )
    }
}
