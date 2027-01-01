public import Datadog_Calls_1
public import Datadog_Calls_2
import Datadog_Contracts_10
public import Datadog_Types_13
public import Datadog_Types_18

extension Datadog.Path.V2.Rum {
    public struct Config: Sendable {
        package let contract: DatadogContracts.API
    }
}

extension Datadog.Path.V2.Rum {
    public var config: Datadog.Path.V2.Rum.Config { .init(contract: contract) }
}

extension Datadog.Path.V2.Rum.Config {
    public func get() async throws(Datadog.Failure) -> Datadog.RUMConfigResponse { try await self.contract.v2.rum.config.get() }

    public func create(data: Datadog.RUMConfigCreateData) async throws(Datadog.Failure) -> Datadog.RUMConfigResponse {
        try await self.contract.v2.rum.config.create(DatadogContracts10.V2.Rum.Config.Request.Create(data: data))
    }

    public func update(data: Datadog.RUMConfigUpdateData) async throws(Datadog.Failure) -> Datadog.RUMConfigResponse {
        try await self.contract.v2.rum.config.update(DatadogContracts10.V2.Rum.Config.Request.Update(data: data))
    }
}
