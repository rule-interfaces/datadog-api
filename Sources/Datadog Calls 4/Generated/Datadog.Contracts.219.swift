public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_25
import Datadog_Contracts_3
public import Datadog_Types_19
public import IETF_RFC_3339

extension Datadog.Path.V2.SecurityMonitoring {
    public struct Signals: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring {
    public var signals: Datadog.Path.V2.SecurityMonitoring.Signals { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.Signals {
    public func list(
        filterQuery: String? = nil,
        filterFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        filterTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        sort: String? = nil,
        pageCursor: String? = nil,
        pageLimit: Int32? = nil
    ) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringSignalsListResponse {
        try await self.contract.v2.securityMonitoring.signals.list(
            DatadogContracts3.V2.SecurityMonitoring.Signals.Request.ListQuery(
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
