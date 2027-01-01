public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_14
public import Datadog_Types_19
public import Datadog_Types_22

extension Datadog.Path.V1.Dashboard.Share {
    public struct Invitation: Sendable {
        package let contract: DatadogContracts.API
        package let token: String
    }
}

extension Datadog.Path.V1.Dashboard.Share {
    public var invitation: Datadog.Path.V1.Dashboard.Share.Invitation { .init(contract: contract, token: token) }
}

extension Datadog.Path.V1.Dashboard.Share.Invitation {
    public func get(pageSize: Int64? = nil, pageNumber: Int64? = nil) async throws(Datadog.Failure) -> Datadog.SharedDashboardInvites {
        try await self.contract.v1.dashboard.`public`.invitation.get(token: self.token, DatadogContracts13.V1.Dashboard.Public.Invitation.Request.GetQuery(pageSize: pageSize, pageNumber: pageNumber))
    }

    public func create(data: Datadog.SharedDashboardInvitesData, meta: Datadog.SharedDashboardInvitesMeta? = nil) async throws(Datadog.Failure) -> Datadog.SharedDashboardInvites {
        try await self.contract.v1.dashboard.`public`.invitation.create(token: self.token, DatadogContracts13.V1.Dashboard.Public.Invitation.Request.Create(data: data, meta: meta))
    }

    public func delete(data: Datadog.SharedDashboardInvitesData, meta: Datadog.SharedDashboardInvitesMeta? = nil) async throws(Datadog.Failure) {
        try await self.contract.v1.dashboard.`public`.invitation.delete(token: self.token, DatadogContracts13.V1.Dashboard.Public.Invitation.Request.Delete(data: data, meta: meta))
    }
}
