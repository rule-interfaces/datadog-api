public import Datadog_Calls_1
import Datadog_Contracts_9
public import Datadog_Types_23

extension Datadog.Path.V2.Fleet {
    public struct Agent: Sendable {
        package let contract: DatadogContracts.API
        package let agentKey: String
    }
}

extension Datadog.Path.V2.Fleet {
    public func agent(_ agentKey: String) -> Datadog.Path.V2.Fleet.Agent { .init(contract: contract, agentKey: agentKey) }
}

extension Datadog.Path.V2.Fleet.Agent {
    public func get(include: String? = nil) async throws(Datadog.Failure) -> Datadog.FleetAgentDetailV2Response {
        try await self.contract.v2.fleet.agents.get(agentKey: self.agentKey, DatadogContracts9.V2.Fleet.Agents.Request.GetQuery(include: include))
    }
}
