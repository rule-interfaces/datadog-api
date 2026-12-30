import Datadog_Contracts_4
public import Datadog_Types
public import Datadog_Types_19
public import Datadog_Types_22

extension Datadog.Path.V2.Apm.Config {
    public struct RetentionFilter: Sendable {
        package let contract: DatadogContracts.API
        package let filterId: String
    }
}

extension Datadog.Path.V2.Apm.Config {
    public func retentionFilter(_ filterId: String) -> Datadog.Path.V2.Apm.Config.RetentionFilter { .init(contract: contract, filterId: filterId) }
}

extension Datadog.Path.V2.Apm.Config.RetentionFilter {
    public func get() async throws(Datadog.Failure) -> Datadog.RetentionFilterResponse { try await self.contract.v2.apm.config.retentionFilters.get(filterId: self.filterId) }

    public func replace(data: Datadog.RetentionFilterUpdateData) async throws(Datadog.Failure) -> Datadog.RetentionFilterResponse {
        try await self.contract.v2.apm.config.retentionFilters.replace(filterId: self.filterId, DatadogContracts4.V2.Apm.Config.RetentionFilters.Request.Replace(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.apm.config.retentionFilters.delete(filterId: self.filterId) }
}
