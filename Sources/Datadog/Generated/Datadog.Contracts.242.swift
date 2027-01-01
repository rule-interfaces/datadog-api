public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_19
public import Datadog_Types_9

extension Datadog.Path.V1.Integration.Aws {
    public struct EventBridge: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V1.Integration.Aws {
    public var eventBridge: Datadog.Path.V1.Integration.Aws.EventBridge { .init(contract: contract) }
}

extension Datadog.Path.V1.Integration.Aws.EventBridge {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list() async throws(Datadog.Failure) -> Datadog.V1AWSEventBridgeListResponse { try await self.contract.v1.integration.aws.eventBridge.list() }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        accountId: String? = nil,
        createEventBus: Bool? = nil,
        eventGeneratorName: String? = nil,
        region: String? = nil
    ) async throws(Datadog.Failure) -> Datadog.V1AWSEventBridgeCreateResponse {
        try await self.contract.v1.integration.aws.eventBridge.create(
            DatadogContracts14.V1.Integration.Aws.EventBridge.Request.Create(accountId: accountId, createEventBus: createEventBus, eventGeneratorName: eventGeneratorName, region: region)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete(accountId: String? = nil, eventGeneratorName: String? = nil, region: String? = nil) async throws(Datadog.Failure) -> Datadog.V1AWSEventBridgeDeleteResponse {
        try await self.contract.v1.integration.aws.eventBridge.delete(
            DatadogContracts14.V1.Integration.Aws.EventBridge.Request.Delete(accountId: accountId, eventGeneratorName: eventGeneratorName, region: region)
        )
    }
}
