public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_10
public import Datadog_Types_16
public import Datadog_Types_24

extension Datadog.Path.V2.OnCall {
    public struct Pages: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.OnCall {
    public var pages: Datadog.Path.V2.OnCall.Pages { .init(contract: contract) }
}

extension Datadog.Path.V2.OnCall.Pages {
    public func list(pageSize: Int64? = nil, pageNumber: Int64? = nil, filterQuery: String? = nil, sort: String? = nil) async throws(Datadog.Failure) -> Datadog.OnCallPagesResponse {
        try await self.contract.v2.onCall.pages.list(DatadogContracts15.V2.OnCall.Pages.Request.ListQuery(pageSize: pageSize, pageNumber: pageNumber, filterQuery: filterQuery, sort: sort))
    }

    public func create(data: Datadog.CreatePageRequestData? = nil) async throws(Datadog.Failure) -> Datadog.CreatePageResponse {
        try await self.contract.v2.onCall.pages.create(DatadogContracts15.V2.OnCall.Pages.Request.Create(data: data))
    }
}
