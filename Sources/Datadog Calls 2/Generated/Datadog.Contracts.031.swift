public import Datadog_Calls_1
import Datadog_Contracts_9
public import Datadog_Types_17

extension Datadog.Path.V2.Fleet {
    public struct AgentVersions: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Fleet {
    public var agentVersions: Datadog.Path.V2.Fleet.AgentVersions { .init(contract: contract) }
}

extension Datadog.Path.V2.Fleet.AgentVersions {
    public func list() async throws(Datadog.Failure) -> Datadog.FleetAgentVersionsV2Response { try await self.contract.v2.fleet.agentVersions.list() }
}
