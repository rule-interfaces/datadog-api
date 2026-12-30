public import Datadog_Types

extension Datadog.Path.V2 {
    public struct DataCapture: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var dataCapture: Datadog.Path.V2.DataCapture { .init(contract: contract) }
}
