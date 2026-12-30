public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_22
public import Datadog_Types_10
public import Datadog_Types_16
public import Datadog_Types_9
public import IETF_RFC_3339

extension Datadog.Path.V1.Dashboard.Lists {
    public struct Manual: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Dashboard.Lists {
    public var manual: Datadog.Path.V1.Dashboard.Lists.Manual { .init(contract: contract) }
}

extension Datadog.Path.V1.Dashboard.Lists.Manual {
    public func list() async throws(Datadog.Failure) -> Datadog.DashboardListListResponse { try await self.contract.v1.dashboard.lists.manual.list() }

    public func create(
        name: String,
        author: Datadog.V1Creator? = nil,
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dashboardCount: Int64? = nil,
        id: Int64? = nil,
        isFavorite: Bool? = nil,
        modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        type: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.DashboardList {
        try await self.contract.v1.dashboard.lists.manual.create(
            DatadogContracts22.V1.Dashboard.Lists.Manual.Request.Create(
                name: name,
                author: author,
                created: created,
                dashboardCount: dashboardCount,
                id: id,
                isFavorite: isFavorite,
                modified: modified,
                type: type
            )
        )
    }
}
