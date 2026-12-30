public import Coder
import Datadog_Contracts_4
public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_2
public import Datadog_Types_23
public import Form
import Form_IETF_RFC_4122
public import IETF_RFC_9562

extension Datadog.Path.V2.AppBuilder {
    public struct Apps: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.AppBuilder {
    public var apps: Datadog.Path.V2.AppBuilder.Apps { .init(contract: contract) }
}

extension Datadog.Path.V2.AppBuilder.Apps {
    public func list(
        limit: Int64? = nil,
        page: Int64? = nil,
        filterUserName: String? = nil,
        filterUserUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        filterName: String? = nil,
        filterQuery: String? = nil,
        filterDeployed: Bool? = nil,
        filterTags: String? = nil,
        filterFavorite: Bool? = nil,
        filterSelfService: Bool? = nil,
        sort: Datadog.Joined<String>? = nil
    ) async throws(Datadog.Failure) -> Datadog.ListAppsResponse {
        try await self.contract.v2.appBuilder.apps.list(
            DatadogContracts4.V2.AppBuilder.Apps.Request.ListQuery(
                limit: limit,
                page: page,
                filterUserName: filterUserName,
                filterUserUuid: filterUserUuid,
                filterName: filterName,
                filterQuery: filterQuery,
                filterDeployed: filterDeployed,
                filterTags: filterTags,
                filterFavorite: filterFavorite,
                filterSelfService: filterSelfService,
                sort: sort
            )
        )
    }

    public func create(data: Datadog.CreateAppRequestData? = nil) async throws(Datadog.Failure) -> Datadog.CreateAppResponse {
        try await self.contract.v2.appBuilder.apps.create(DatadogContracts4.V2.AppBuilder.Apps.Request.Create(data: data))
    }

    public func delete(data: [Datadog.DeleteAppsRequestDataItems]? = nil) async throws(Datadog.Failure) -> Datadog.DeleteAppsResponse {
        try await self.contract.v2.appBuilder.apps.delete(DatadogContracts4.V2.AppBuilder.Apps.Request.DeleteRequest(data: data))
    }
}
