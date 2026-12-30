import Datadog_Contracts_4
public import Datadog_Types
public import Datadog_Types_19
public import Datadog_Types_22

extension Datadog.Path.V2.Apm.Config {
    public struct RetentionFilters: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Apm.Config {
    public var retentionFilters: Datadog.Path.V2.Apm.Config.RetentionFilters { .init(contract: contract) }
}

extension Datadog.Path.V2.Apm.Config.RetentionFilters {
    public func list() async throws(Datadog.Failure) -> Datadog.RetentionFiltersResponse { try await self.contract.v2.apm.config.retentionFilters.list() }

    public func create(data: Datadog.RetentionFilterCreateData) async throws(Datadog.Failure) -> Datadog.RetentionFilterCreateResponse {
        try await self.contract.v2.apm.config.retentionFilters.create(DatadogContracts4.V2.Apm.Config.RetentionFilters.Request.Create(data: data))
    }
}
