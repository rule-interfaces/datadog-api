public import Datadog_Calls_1
import Datadog_Contracts_10
public import Datadog_Types_17

extension Datadog.Path.V2.Incident.Ai {
    public struct Postmortem: Sendable {
        package let contract: DatadogContracts.API
        package let incidentId: String
    }
}

extension Datadog.Path.V2.Incident.Ai {
    public var postmortem: Datadog.Path.V2.Incident.Ai.Postmortem { .init(contract: contract, incidentId: incidentId) }
}

extension Datadog.Path.V2.Incident.Ai.Postmortem {
    public func create() async throws(Datadog.Failure) -> Datadog.IncidentAIPostmortemResponse { try await self.contract.v2.incidents.ai.postmortem.create(incidentId: self.incidentId) }
}
