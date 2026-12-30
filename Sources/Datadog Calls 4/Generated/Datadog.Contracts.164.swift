public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_19
public import Datadog_Types_22

extension Datadog.Path.V2.SecurityMonitoring.Configuration {
    public struct SecurityFilters: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Configuration {
    public var securityFilters: Datadog.Path.V2.SecurityMonitoring.Configuration.SecurityFilters { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.Configuration.SecurityFilters {
    public func list() async throws(Datadog.Failure) -> Datadog.SecurityFiltersResponse { try await self.contract.v2.securityMonitoring.configuration.securityFilters.list() }

    public func create(data: Datadog.SecurityFilterCreateData) async throws(Datadog.Failure) -> Datadog.SecurityFilterResponse {
        try await self.contract.v2.securityMonitoring.configuration.securityFilters.create(DatadogContracts2.V2.SecurityMonitoring.Configuration.SecurityFilters.Request.Create(data: data))
    }
}
