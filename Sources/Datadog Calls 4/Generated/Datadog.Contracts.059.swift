public import Datadog_Calls_1
import Datadog_Contracts_18
public import Datadog_Types_23

extension Datadog.Path.V2 {
    public struct SamlConfigurations: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var samlConfigurations: Datadog.Path.V2.SamlConfigurations { .init(contract: contract) }
}

extension Datadog.Path.V2.SamlConfigurations {
    public func list() async throws(Datadog.Failure) -> Datadog.SAMLConfigurationsResponse { try await self.contract.v2.samlConfigurations.list() }
}
