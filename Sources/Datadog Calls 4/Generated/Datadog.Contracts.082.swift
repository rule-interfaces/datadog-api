public import Datadog_Calls_1
import Datadog_Contracts_1
import Datadog_Contracts_25
public import Datadog_Types_16

extension Datadog.Path.V2.Security.Asm {
    public struct ServiceFilter: Sendable {
        package let contract: DatadogContracts.API
        package let serviceFilter: String
    }
}

extension Datadog.Path.V2.Security.Asm {
    public func serviceFilter(_ serviceFilter: String) -> Datadog.Path.V2.Security.Asm.ServiceFilter { .init(contract: contract, serviceFilter: serviceFilter) }
}

extension Datadog.Path.V2.Security.Asm.ServiceFilter {
    public func get() async throws(Datadog.Failure) -> Datadog.ApplicationSecurityServicesResponse { try await self.contract.v2.security.asm.services.get(serviceFilter: self.serviceFilter) }
}
