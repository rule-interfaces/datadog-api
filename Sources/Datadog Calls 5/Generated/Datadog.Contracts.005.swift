public import Datadog_Calls_1
public import Datadog_Contracts_19

extension Datadog.Path.V2.Services {
    public struct Service: Sendable {
        package let contract: DatadogContracts.API
        package let serviceName: String
    }
}

extension Datadog.Path.V2.Services {
    public func service(_ serviceName: String) -> Datadog.Path.V2.Services.Service { .init(contract: contract, serviceName: serviceName) }
}

extension Datadog.Path.V2.Services.Service {
    public func get(schemaVersion: DatadogContracts19.V2.Services.Definitions.Request.GetQuery.SchemaVersion? = nil) async throws(Datadog.Failure) -> Datadog.ServiceDefinitionGetResponse {
        try await self.contract.v2.services.definitions.get(serviceName: self.serviceName, DatadogContracts19.V2.Services.Definitions.Request.GetQuery(schemaVersion: schemaVersion))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.services.definitions.delete(serviceName: self.serviceName) }
}
