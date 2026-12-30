import Datadog_Contracts_7
public import Datadog_Types
public import Datadog_Types_16

extension Datadog.Path.V2.Deletion.Request {
    public struct Cancel: Sendable {
        package let contract: DatadogContracts.API
        package let id: String
    }
}

extension Datadog.Path.V2.Deletion.Request {
    public var cancel: Datadog.Path.V2.Deletion.Request.Cancel { .init(contract: contract, id: id) }
}

extension Datadog.Path.V2.Deletion.Request.Cancel {
    public func replace() async throws(Datadog.Failure) -> Datadog.CancelDataDeletionResponseBody { try await self.contract.v2.deletion.requests.cancel.replace(id: self.id) }
}
