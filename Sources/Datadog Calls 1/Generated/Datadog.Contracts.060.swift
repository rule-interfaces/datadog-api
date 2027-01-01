public import Datadog_Types

extension Datadog.Path.V2 {
    public struct AppBuilder: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var appBuilder: Datadog.Path.V2.AppBuilder { .init(contract: contract) }
}
