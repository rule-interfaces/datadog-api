public import Datadog_Calls_1
import Datadog_Contracts_2
import Datadog_Contracts_25
public import Datadog_Types_23

extension Datadog.Path.V2.SecurityMonitoring.ContentPacks {
    public struct States: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.SecurityMonitoring.ContentPacks {
    public var states: Datadog.Path.V2.SecurityMonitoring.ContentPacks.States { .init(contract: contract) }
}

extension Datadog.Path.V2.SecurityMonitoring.ContentPacks.States {
    public func list() async throws(Datadog.Failure) -> Datadog.SecurityMonitoringContentPackStatesResponse { try await self.contract.v2.securityMonitoring.contentPacks.states.list() }
}
