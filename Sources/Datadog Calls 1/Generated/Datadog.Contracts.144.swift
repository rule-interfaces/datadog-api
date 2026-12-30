public import Datadog_Types

extension Datadog.Path.V2 {
    public struct Cloudinventoryservice: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var cloudinventoryservice: Datadog.Path.V2.Cloudinventoryservice { .init(contract: contract) }
}
