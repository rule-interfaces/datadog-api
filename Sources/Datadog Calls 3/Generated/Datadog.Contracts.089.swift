public import Datadog_Calls_1
import Datadog_Contracts_14
public import Datadog_Types_24

extension Datadog.Path.V2.Logs.Config {
    public struct CustomDestinations: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Logs.Config {
    public var customDestinations: Datadog.Path.V2.Logs.Config.CustomDestinations { .init(contract: contract) }
}

extension Datadog.Path.V2.Logs.Config.CustomDestinations {
    public func list() async throws(Datadog.Failure) -> Datadog.CustomDestinationsResponse { try await self.contract.v2.logs.config.customDestinations.list() }

    public func create(data: Datadog.CustomDestinationCreateRequestDefinition? = nil) async throws(Datadog.Failure) -> Datadog.CustomDestinationResponse {
        try await self.contract.v2.logs.config.customDestinations.create(DatadogContracts14.V2.Logs.Config.CustomDestinations.Request.Create(data: data))
    }
}
