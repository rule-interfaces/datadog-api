public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_19
public import Datadog_Types_22

extension Datadog.Path.V2.SecurityMonitoring.Configuration {
    public struct SecurityFilter: Sendable {
        package let contract: DatadogContracts.API
        package let securityFilterId: String
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Configuration {
    public func securityFilter(_ securityFilterId: String) -> Datadog.Path.V2.SecurityMonitoring.Configuration.SecurityFilter { .init(contract: contract, securityFilterId: securityFilterId) }
}

extension Datadog.Path.V2.SecurityMonitoring.Configuration.SecurityFilter {
    public func get() async throws(Datadog.Failure) -> Datadog.SecurityFilterResponse {
        try await self.contract.v2.securityMonitoring.configuration.securityFilters.get(securityFilterId: self.securityFilterId)
    }

    public func update(data: Datadog.SecurityFilterUpdateData) async throws(Datadog.Failure) -> Datadog.SecurityFilterResponse {
        try await self.contract.v2.securityMonitoring.configuration.securityFilters.update(
            securityFilterId: self.securityFilterId,
            DatadogContracts2.V2.SecurityMonitoring.Configuration.SecurityFilters.Request.Update(data: data)
        )
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.securityMonitoring.configuration.securityFilters.delete(securityFilterId: self.securityFilterId) }
}
