import Datadog_Contracts_4
public import Datadog_Types
public import Datadog_Types_17

extension Datadog.Path.V2.Apicatalog {
    public struct Api: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Apicatalog {
    public var api: Datadog.Path.V2.Apicatalog.Api { .init(contract: contract) }
}

extension Datadog.Path.V2.Apicatalog.Api {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(query: String? = nil, pageLimit: Int64? = nil, pageOffset: Int64? = nil) async throws(Datadog.Failure) -> Datadog.ListAPIsResponse {
        try await self.contract.v2.apicatalog.api.list(DatadogContracts4.V2.Apicatalog.Api.Request.ListQuery(query: query, pageLimit: pageLimit, pageOffset: pageOffset))
    }
}
