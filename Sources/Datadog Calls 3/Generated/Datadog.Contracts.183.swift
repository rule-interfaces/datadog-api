public import Datadog_Calls_1
import Datadog_Contracts_15
public import Datadog_Types_18

extension Datadog.Path.V2.OnCall {
    public struct Teams: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.OnCall {
    public var teams: Datadog.Path.V2.OnCall.Teams { .init(contract: contract) }
}

extension Datadog.Path.V2.OnCall.Teams {
    public func list() async throws(Datadog.Failure) -> Datadog.OnCallTeamsResponse { try await self.contract.v2.onCall.teams.list() }
}
