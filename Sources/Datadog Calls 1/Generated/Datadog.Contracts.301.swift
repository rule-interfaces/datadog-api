import Datadog_Contracts_7
public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_16
public import HTTP
public import HTTP_Router_Reply

extension Datadog.Path.V2.Dora {
    public struct Failure: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Dora {
    public var failure: Datadog.Path.V2.Dora.Failure { .init(contract: contract) }
}

extension Datadog.Path.V2.Dora.Failure {
    public func create(data: Datadog.DORAFailureRequestData) async throws(Datadog.Failure) -> Datadog.DORAFailureResponse {
        try await self.contract.v2.dora.failure.create(DatadogContracts7.V2.Dora.Failure.Request.Create(data: data)).body
    }

    public func createReply(data: Datadog.DORAFailureRequestData) async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Datadog.DORAFailureResponse> {
        try await self.contract.v2.dora.failure.create(DatadogContracts7.V2.Dora.Failure.Request.Create(data: data))
    }
}
