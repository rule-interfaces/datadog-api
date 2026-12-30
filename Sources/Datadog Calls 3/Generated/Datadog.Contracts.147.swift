public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_21
public import Datadog_Types_23

extension Datadog.Path.V2.Monitor {
    public struct Policy: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Monitor {
    public var policy: Datadog.Path.V2.Monitor.Policy { .init(contract: contract) }
}

extension Datadog.Path.V2.Monitor.Policy {
    public func list() async throws(Datadog.Failure) -> Datadog.MonitorConfigPolicyListResponse { try await self.contract.v2.monitor.policy.list() }

    public func create(data: Datadog.MonitorConfigPolicyCreateData) async throws(Datadog.Failure) -> Datadog.MonitorConfigPolicyResponse {
        try await self.contract.v2.monitor.policy.create(DatadogContracts15.V2.Monitor.Policy.Request.Create(data: data))
    }
}
