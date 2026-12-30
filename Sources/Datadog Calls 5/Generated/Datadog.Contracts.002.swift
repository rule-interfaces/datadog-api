public import Datadog_Calls_1
import Datadog_Contracts_19
public import Datadog_Types_22
public import Datadog_Types_24

extension Datadog.Path.V2 {
    public struct ServiceAccounts: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var serviceAccounts: Datadog.Path.V2.ServiceAccounts { .init(contract: contract) }
}

extension Datadog.Path.V2.ServiceAccounts {
    public func create(data: Datadog.ServiceAccountCreateData) async throws(Datadog.Failure) -> Datadog.UserResponse {
        try await self.contract.v2.serviceAccounts.create(DatadogContracts19.V2.ServiceAccounts.Request.Create(data: data))
    }
}
