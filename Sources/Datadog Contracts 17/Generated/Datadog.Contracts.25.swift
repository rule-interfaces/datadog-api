public import Datadog_Types
public import Datadog_Types_24
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts17.V2.RemoteConfig.Products.Rum {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configs: Configs.Interface, Sendable {
        public protocol Interface {
            func get(configId: String) async throws(Datadog.Failure) -> Datadog.RUMSdkConfigResponse
            func replace(configId: String, _ request: DatadogContracts17.V2.RemoteConfig.Products.Rum.Configs.Request.Replace) async throws(Datadog.Failure) -> Datadog.RUMSdkConfigResponse
        }
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Rum.Configs: HTTP.Interface {}

extension DatadogContracts17.V2.RemoteConfig.Products.Rum.Configs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/remote_config/products/rum/configs"
        \.configId
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Rum.Configs.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/remote_config/products/rum/configs"
        \.configId
        HTTP.Body.json(DatadogContracts17.V2.RemoteConfig.Products.Rum.Configs.Request.Replace.self)
    }
}

extension DatadogContracts17.V2.RemoteConfig.Products.Rum.Configs {
    public enum Request {}
}

extension DatadogContracts17.V2.RemoteConfig.Products.Rum.Configs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RUMSdkConfigUpdateData

        public init(data: Datadog.RUMSdkConfigUpdateData) {
            self.data = data
        }
    }
}
