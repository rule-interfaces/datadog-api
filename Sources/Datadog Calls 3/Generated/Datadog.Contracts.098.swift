public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_24

extension Datadog.Path.V2.Logs.Config {
    public struct CustomDestination: Sendable {
        package let contract: DatadogContracts.API
        package let customDestinationId: String
    }
}

extension Datadog.Path.V2.Logs.Config {
    public func customDestination(_ customDestinationId: String) -> Datadog.Path.V2.Logs.Config.CustomDestination { .init(contract: contract, customDestinationId: customDestinationId) }
}

extension Datadog.Path.V2.Logs.Config.CustomDestination {
    public func get() async throws(Datadog.Failure) -> Datadog.CustomDestinationResponse {
        try await self.contract.v2.logs.config.customDestinations.get(customDestinationId: self.customDestinationId)
    }

    public func update(data: Datadog.CustomDestinationUpdateRequestDefinition? = nil) async throws(Datadog.Failure) -> Datadog.CustomDestinationResponse {
        try await self.contract.v2.logs.config.customDestinations.update(customDestinationId: self.customDestinationId, DatadogContracts14.V2.Logs.Config.CustomDestinations.Request.Update(data: data))
    }

    public func delete() async throws(Datadog.Failure) { try await self.contract.v2.logs.config.customDestinations.delete(customDestinationId: self.customDestinationId) }
}
