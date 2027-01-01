public import Datadog_Contracts_1
public import Datadog_Types_22
public import Datadog_Types_24

extension Datadog.Path.V2 {
    public struct AuthnMappings: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var authnMappings: Datadog.Path.V2.AuthnMappings { .init(contract: contract) }
}

extension Datadog.Path.V2.AuthnMappings {
    public func list(
        pageSize: Int64? = nil,
        pageNumber: Int64? = nil,
        sort: String? = nil,
        filter: String? = nil,
        resourceType: DatadogContracts1.V2.AuthnMappings.Request.ListQuery.ResourceType? = nil
    ) async throws(Datadog.Failure) -> Datadog.AuthNMappingsResponse {
        try await self.contract.v2.authnMappings.list(
            DatadogContracts1.V2.AuthnMappings.Request.ListQuery(pageSize: pageSize, pageNumber: pageNumber, sort: sort, filter: filter, resourceType: resourceType)
        )
    }

    public func create(data: Datadog.AuthNMappingCreateData) async throws(Datadog.Failure) -> Datadog.AuthNMappingResponse {
        try await self.contract.v2.authnMappings.create(DatadogContracts1.V2.AuthnMappings.Request.Create(data: data))
    }
}
