import Datadog_Contracts_3
public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_16
public import HTTP
public import HTTP_Router_Reply

extension Datadog.Path.V2.Dora {
    public struct Deployment: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Dora {
    public var deployment: Datadog.Path.V2.Dora.Deployment { .init(contract: contract) }
}

extension Datadog.Path.V2.Dora.Deployment {
    public func create(data: Datadog.DORADeploymentRequestData) async throws(Datadog.Failure) -> Datadog.DORADeploymentResponse {
        try await self.contract.v2.dora.deployment.create(DatadogContracts3.V2.Dora.Deployment.Request.Create(data: data)).body
    }

    public func createReply(data: Datadog.DORADeploymentRequestData) async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Datadog.DORADeploymentResponse> {
        try await self.contract.v2.dora.deployment.create(DatadogContracts3.V2.Dora.Deployment.Request.Create(data: data))
    }
}
