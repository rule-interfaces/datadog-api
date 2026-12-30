public import Datadog_Calls_1
import Datadog_Contracts_9
public import Datadog_Types_17

extension Datadog.Path.V2.Governance {
    public struct Config: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Governance {
    public var config: Datadog.Path.V2.Governance.Config { .init(contract: contract) }
}

extension Datadog.Path.V2.Governance.Config {
    public func get() async throws(Datadog.Failure) -> Datadog.GovernanceConfigResponse { try await self.contract.v2.governance.config.get() }
}
