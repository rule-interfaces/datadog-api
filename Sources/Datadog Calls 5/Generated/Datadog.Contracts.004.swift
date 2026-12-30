public import Datadog_Calls_1
public import Datadog_Contracts_19
public import Datadog_Types_22

extension Datadog.Path.V2.Services {
    public struct Definitions: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Services {
    public var definitions: Datadog.Path.V2.Services.Definitions { .init(contract: contract) }
}

extension Datadog.Path.V2.Services.Definitions {
    public func list(
        pageSize: Int64? = nil,
        pageNumber: Int64? = nil,
        schemaVersion: DatadogContracts19.V2.Services.Definitions.Request.ListQuery.SchemaVersion? = nil
    ) async throws(Datadog.Failure) -> Datadog.ServiceDefinitionsListResponse {
        try await self.contract.v2.services.definitions.list(DatadogContracts19.V2.Services.Definitions.Request.ListQuery(pageSize: pageSize, pageNumber: pageNumber, schemaVersion: schemaVersion))
    }

    public func create(_ request: Datadog.ServiceDefinitionsCreateRequest) async throws(Datadog.Failure) -> Datadog.ServiceDefinitionCreateResponse {
        try await self.contract.v2.services.definitions.create(request)
    }
}
