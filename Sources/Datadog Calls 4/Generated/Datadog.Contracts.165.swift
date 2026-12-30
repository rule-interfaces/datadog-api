public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_23

extension Datadog.Path.V2.SecurityMonitoring.Configuration.SecurityFilters {
    public struct Versions: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Configuration.SecurityFilters {
    public var versions: Datadog.Path.V2.SecurityMonitoring.Configuration.SecurityFilters.Versions { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.Configuration.SecurityFilters.Versions {
    public func list() async throws(Datadog.Failure) -> Datadog.SecurityFilterVersionsResponse { try await self.contract.v2.securityMonitoring.configuration.securityFilters.versions.list() }
}
