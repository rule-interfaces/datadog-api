public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_14
public import Datadog_Types_19

extension Datadog.Path.V2.SecurityMonitoring.Datasets {
    public struct Dependencies: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.Datasets {
    public var dependencies: Datadog.Path.V2.SecurityMonitoring.Datasets.Dependencies { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.Datasets.Dependencies {
    public func create(data: Datadog.SecurityMonitoringDatasetDependenciesRequestData) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringDatasetDependenciesResponse {
        try await self.contract.v2.securityMonitoring.datasets.dependencies.create(DatadogContracts2.V2.SecurityMonitoring.Datasets.Dependencies.Request.Create(data: data))
    }
}
