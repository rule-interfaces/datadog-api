public import Datadog_Types

extension Datadog.Path.V2.Deletion {
    public struct Request: Sendable {
        package let contract: DatadogContracts.API
        package let id: String
    }
}

extension Datadog.Path.V2.Deletion {
    public func request(_ id: String) -> Datadog.Path.V2.Deletion.Request { .init(contract: contract, id: id) }
}
