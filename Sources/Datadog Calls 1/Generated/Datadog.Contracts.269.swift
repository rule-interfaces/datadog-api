public import Datadog_Types

extension Datadog.Path.V2.Deletion {
    public struct Data: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Deletion {
    public var data: Datadog.Path.V2.Deletion.Data { .init(contract: contract) }
}
