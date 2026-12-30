public import Datadog_Calls_1

extension Datadog.Path.V2.Incident {
    public struct Relationships: Sendable {
        package let contract: DatadogContracts.API
        package let incidentId: String
    }
}

extension Datadog.Path.V2.Incident {
    public var relationships: Datadog.Path.V2.Incident.Relationships { .init(contract: contract, incidentId: incidentId) }
}
