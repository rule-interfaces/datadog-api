public import Datadog_Calls_1
import Datadog_Contracts_9
public import Datadog_Types_16
public import Datadog_Types_9

extension Datadog.Path.V2 {
    public struct Governance: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var governance: Datadog.Path.V2.Governance { .init(contract: contract) }
}

extension Datadog.Path.V2.Governance {
    public func get() async throws(Datadog.Failure) -> Datadog.AiGatewayGovernanceResponse { try await self.contract.v2.governance.get() }

    public func replace(data: Datadog.AiGatewayGovernanceReplaceData) async throws(Datadog.Failure) -> Datadog.AiGatewayGovernanceResponse {
        try await self.contract.v2.governance.replace(DatadogContracts9.V2.Governance.Request.Replace(data: data))
    }
}
