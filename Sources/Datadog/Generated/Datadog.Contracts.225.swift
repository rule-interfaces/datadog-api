public import Coder
public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_10
public import Datadog_Types_2
public import Datadog_Types_9
public import IETF_RFC_3339

extension Datadog.Path.V1.Dashboard.Lists {
    public struct List: Sendable {
        package let contract: DatadogContracts.API
        package let listId: Int64
    }
}

extension Datadog.Path.V1.Dashboard.Lists {
    public func list(_ listId: Int64) -> Datadog.Path.V1.Dashboard.Lists.List { .init(contract: contract, listId: listId) }
}

extension Datadog.Path.V1.Dashboard.Lists.List {
    public func get() async throws(Datadog.Failure) -> Datadog.DashboardList { try await self.contract.v1.dashboard.lists.manual.get(listId: self.listId) }

    public func replace(
        name: String,
        author: Datadog.V1Creator? = nil,
        created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dashboardCount: Int64? = nil,
        id: Int64? = nil,
        isFavorite: Bool? = nil,
        modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        type: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.DashboardList {
        try await self.contract.v1.dashboard.lists.manual.replace(
            listId: self.listId,
            DatadogContracts13.V1.Dashboard.Lists.Manual.Request.Replace(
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

    public func delete() async throws(Datadog.Failure) -> Datadog.DashboardListDeleteResponse { try await self.contract.v1.dashboard.lists.manual.delete(listId: self.listId) }
}
