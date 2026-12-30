public import Datadog_Calls_1

extension Datadog.Path.V2.Incident {
    public struct Ai: Sendable {
        package let contract: DatadogContracts.API
        package let incidentId: String
    }
}

extension Datadog.Path.V2.Incident {
    public var ai: Datadog.Path.V2.Incident.Ai { .init(contract: contract, incidentId: incidentId) }
}
