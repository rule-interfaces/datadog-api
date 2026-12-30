public import Datadog_Calls_1
import Datadog_Contracts_13
public import Datadog_Types_17

extension Datadog.Path.V2 {
    public struct Integrations: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var integrations: Datadog.Path.V2.Integrations { .init(contract: contract) }
}

extension Datadog.Path.V2.Integrations {
    public func list() async throws(Datadog.Failure) -> Datadog.ListIntegrationsResponse { try await self.contract.v2.integrations.list() }
}
