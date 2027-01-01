import Datadog_Contracts_4
public import Datadog_Types
public import Datadog_Types_24

extension Datadog.Path.V2.Governance {
    public struct Control: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Governance {
    public var control: Datadog.Path.V2.Governance.Control { .init(contract: contract) }
}

extension Datadog.Path.V2.Governance.Control {
    public func list() async throws(Datadog.Failure) -> Datadog.GovernanceControlsResponse { try await self.contract.v2.governance.control.list() }
}
