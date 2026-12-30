public import Datadog_Calls_1

extension Datadog.Path.V2.Incident {
    public struct Cases: Sendable {
        package let contract: DatadogContracts.API
        package let incidentId: String
    }
}

extension Datadog.Path.V2.Incident {
    public var cases: Datadog.Path.V2.Incident.Cases { .init(contract: contract, incidentId: incidentId) }
}
