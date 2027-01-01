public import Datadog_Calls_1

extension Datadog.Path.V2.Incident {
    public struct Pages: Sendable {
        package let contract: DatadogContracts.API
        package let incidentId: String
    }
}

extension Datadog.Path.V2.Incident {
    public var pages: Datadog.Path.V2.Incident.Pages { .init(contract: contract, incidentId: incidentId) }
}
