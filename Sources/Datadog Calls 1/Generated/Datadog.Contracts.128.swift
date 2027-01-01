public import Datadog_Contracts_2
public import Datadog_Types_9
public import JSON

extension Datadog.Path.V2 {
    public struct Cilogs: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2 {
    public var cilogs: Datadog.Path.V2.Cilogs { .init(contract: contract) }
}

extension Datadog.Path.V2.Cilogs {
    public func create(_ headers: DatadogContracts2.V2.Cilogs.Request.CreateHeaders, _ request: [Datadog.CILogItem]) async throws(Datadog.Failure) -> JSON {
        try await self.contract.v2.cilogs.create(headers, request)
    }
}
