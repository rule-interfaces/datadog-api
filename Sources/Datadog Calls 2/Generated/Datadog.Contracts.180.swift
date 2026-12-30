public import Datadog_Calls_1
import Datadog_Contracts_12
public import Datadog_Types_15
public import Datadog_Types_22
public import Datadog_Types_9

extension Datadog.Path.V2.Integration.Aws {
    public struct EventBridge: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Integration.Aws {
    public var eventBridge: Datadog.Path.V2.Integration.Aws.EventBridge { .init(contract: contract) }
}

extension Datadog.Path.V2.Integration.Aws.EventBridge {
    public func list() async throws(Datadog.Failure) -> Datadog.AWSEventBridgeListResponse { try await self.contract.v2.integration.aws.eventBridge.list() }

    public func create(data: Datadog.AWSEventBridgeCreateRequestData) async throws(Datadog.Failure) -> Datadog.AWSEventBridgeCreateResponse {
        try await self.contract.v2.integration.aws.eventBridge.create(DatadogContracts12.V2.Integration.Aws.EventBridge.Request.Create(data: data))
    }

    public func delete(data: Datadog.AWSEventBridgeDeleteRequestData) async throws(Datadog.Failure) -> Datadog.AWSEventBridgeDeleteResponse {
        try await self.contract.v2.integration.aws.eventBridge.delete(DatadogContracts12.V2.Integration.Aws.EventBridge.Request.Delete(data: data))
    }
}
