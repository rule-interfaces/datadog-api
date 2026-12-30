public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_23

extension Datadog.Path.V2.Security.Siem.IocExplorer {
    public struct Indicator: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security.Siem.IocExplorer {
    public var indicator: Datadog.Path.V2.Security.Siem.IocExplorer.Indicator { .init(contract: contract) }
}

extension Datadog.Path.V2.Security.Siem.IocExplorer.Indicator {
    public func get(
        indicator: String,
        ocsf: Bool? = nil,
        includeTriageHistory: Bool? = nil,
        triageHistoryLimit: Int32? = nil,
        triageHistoryOffset: Int32? = nil
    ) async throws(Datadog.Failure) -> Datadog.GetIoCIndicatorResponse {
        try await self.contract.v2.security.siem.iocExplorer.indicator.get(
            DatadogContracts1.V2.Security.Siem.IocExplorer.Indicator.Request.GetQuery(
                indicator: indicator,
                ocsf: ocsf,
                includeTriageHistory: includeTriageHistory,
                triageHistoryLimit: triageHistoryLimit,
                triageHistoryOffset: triageHistoryOffset
            )
        )
    }
}
