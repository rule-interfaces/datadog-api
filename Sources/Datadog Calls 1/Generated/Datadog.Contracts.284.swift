import Datadog_Contracts_3
public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_16
public import HTTP
public import HTTP_Router_Reply

extension Datadog.Path.V2.Dora {
    public struct Incident: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Dora {
    public var incident: Datadog.Path.V2.Dora.Incident { .init(contract: contract) }
}

extension Datadog.Path.V2.Dora.Incident {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(data: Datadog.DORAFailureRequestData) async throws(Datadog.Failure) -> Datadog.DORAFailureResponse {
        try await self.contract.v2.dora.incident.create(DatadogContracts3.V2.Dora.Incident.Request.Create(data: data)).body
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func createReply(data: Datadog.DORAFailureRequestData) async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Datadog.DORAFailureResponse> {
        try await self.contract.v2.dora.incident.create(DatadogContracts3.V2.Dora.Incident.Request.Create(data: data))
    }
}
