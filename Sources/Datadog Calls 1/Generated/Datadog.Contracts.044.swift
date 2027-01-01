public import Datadog_Types

extension Datadog.Path.V2.Annotation {
    public struct Page: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Annotation {
    public var page: Datadog.Path.V2.Annotation.Page { .init(contract: contract) }
}
