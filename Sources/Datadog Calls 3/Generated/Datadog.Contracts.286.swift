public import Datadog_Calls_1
import Datadog_Contracts_17
public import Datadog_Types_24

extension Datadog.Path.V2.RemoteConfig.Products.Rum {
    public struct Config: Sendable {
        package let contract: DatadogContracts.API
        package let configId: String
    }
}

extension Datadog.Path.V2.RemoteConfig.Products.Rum {
    public func config(_ configId: String) -> Datadog.Path.V2.RemoteConfig.Products.Rum.Config { .init(contract: contract, configId: configId) }
}

extension Datadog.Path.V2.RemoteConfig.Products.Rum.Config {
    public func get() async throws(Datadog.Failure) -> Datadog.RUMSdkConfigResponse { try await self.contract.v2.remoteConfig.products.rum.configs.get(configId: self.configId) }

    public func replace(data: Datadog.RUMSdkConfigUpdateData) async throws(Datadog.Failure) -> Datadog.RUMSdkConfigResponse {
        try await self.contract.v2.remoteConfig.products.rum.configs.replace(configId: self.configId, DatadogContracts17.V2.RemoteConfig.Products.Rum.Configs.Request.Replace(data: data))
    }
}
