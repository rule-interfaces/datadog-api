import Datadog_Contracts_4
public import Datadog_Types
public import Datadog_Types_22

extension Datadog.Path.V2.Apm {
    public struct Services: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Apm {
    public var services: Datadog.Path.V2.Apm.Services { .init(contract: contract) }
}

extension Datadog.Path.V2.Apm.Services {
    public func get(filterEnv: String) async throws(Datadog.Failure) -> Datadog.ServiceList {
        try await self.contract.v2.apm.services.get(DatadogContracts4.V2.Apm.Services.Request.GetQuery(filterEnv: filterEnv))
    }
}
