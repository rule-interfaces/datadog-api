public import Datadog_Types

extension Datadog.Path.V2.Agenthealth {
    public struct Resource: Sendable {
        package let contract: DatadogContracts.API
        package let resourceId: String
    }
}

extension Datadog.Path.V2.Agenthealth {
    public func resource(_ resourceId: String) -> Datadog.Path.V2.Agenthealth.Resource { .init(contract: contract, resourceId: resourceId) }
}
