public import Datadog_Calls_1
public import Datadog_Contracts_9
public import Datadog_Types_17
public import HTTP
public import HTTP_Router_Reply

extension Datadog.Path.V2.Fleet.Deployments {
    public struct Configure: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Fleet.Deployments {
    public var configure: Datadog.Path.V2.Fleet.Deployments.Configure { .init(contract: contract) }
}

extension Datadog.Path.V2.Fleet.Deployments.Configure {
    public func callAsFunction(data: Datadog.FleetDeploymentConfigureV2Create) async throws(Datadog.Failure) -> DatadogContracts9.V2.Fleet.Deployments.Configure.Reply.CallAsFunctionReply {
        try await self.contract.v2.fleet.deployments.configure(DatadogContracts9.V2.Fleet.Deployments.Configure.RequestValues.CallAsFunction(data: data)).body
    }

    public func reply(
        data: Datadog.FleetDeploymentConfigureV2Create
    ) async throws(Datadog.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, DatadogContracts9.V2.Fleet.Deployments.Configure.Reply.CallAsFunctionReply> {
        try await self.contract.v2.fleet.deployments.configure(DatadogContracts9.V2.Fleet.Deployments.Configure.RequestValues.CallAsFunction(data: data))
    }
}
