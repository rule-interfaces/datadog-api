public import Datadog_Calls_1
public import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_23

extension Datadog.Path.V2.Security.Siem {
    public struct IocExplorer: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Security.Siem {
    public var iocExplorer: Datadog.Path.V2.Security.Siem.IocExplorer { .init(contract: contract) }
}

extension Datadog.Path.V2.Security.Siem.IocExplorer {
    public func list(
        limit: Int32? = nil,
        offset: Int32? = nil,
        query: String? = nil,
        sortColumn: String? = nil,
        sortOrder: String? = nil,
        ocsf: Bool? = nil,
        workedBy: String? = nil,
        triageState: DatadogContracts1.V2.Security.Siem.IocExplorer.Request.ListQuery.TriageState? = nil
    ) async throws(Datadog.Failure) -> Datadog.IoCExplorerListResponse {
        try await self.contract.v2.security.siem.iocExplorer.list(
            DatadogContracts1.V2.Security.Siem.IocExplorer.Request.ListQuery(
                limit: limit,
                offset: offset,
                query: query,
                sortColumn: sortColumn,
                sortOrder: sortOrder,
                ocsf: ocsf,
                workedBy: workedBy,
                triageState: triageState
            )
        )
    }
}
