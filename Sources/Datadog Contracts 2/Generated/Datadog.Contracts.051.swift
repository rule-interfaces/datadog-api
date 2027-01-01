public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_20
public import Datadog_Types_22
public import Datadog_Types_9
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts2.V2.Cost {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AzureUcConfig: AzureUcConfig.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.AzureUCConfigsResponse
            func create(_ request: DatadogContracts2.V2.Cost.AzureUcConfig.Request.Create) async throws(Datadog.Failure) -> Datadog.AzureUCConfigPairsResponse
            func get(cloudAccountId: Int64) async throws(Datadog.Failure) -> Datadog.UCConfigPair
            func update(cloudAccountId: Int64, _ request: DatadogContracts2.V2.Cost.AzureUcConfig.Request.Update) async throws(Datadog.Failure) -> Datadog.AzureUCConfigPairsResponse
            func delete(cloudAccountId: Int64) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts2.V2.Cost.AzureUcConfig: HTTP.Interface {}

extension DatadogContracts2.V2.Cost.AzureUcConfig.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cost/azure_uc_config"
    }
}

extension DatadogContracts2.V2.Cost.AzureUcConfig.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/cost/azure_uc_config"
        HTTP.Body.json(DatadogContracts2.V2.Cost.AzureUcConfig.Request.Create.self)
    }
}

extension DatadogContracts2.V2.Cost.AzureUcConfig.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cost/azure_uc_config"
        \.cloudAccountId
    }
}

extension DatadogContracts2.V2.Cost.AzureUcConfig.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/cost/azure_uc_config"
        \.cloudAccountId
        HTTP.Body.json(DatadogContracts2.V2.Cost.AzureUcConfig.Request.Update.self)
    }
}

extension DatadogContracts2.V2.Cost.AzureUcConfig.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/cost/azure_uc_config"
        \.cloudAccountId
    }
}

extension DatadogContracts2.V2.Cost.AzureUcConfig {
    public enum Request {}
}

extension DatadogContracts2.V2.Cost.AzureUcConfig.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AzureUCConfigPostData

        public init(data: Datadog.AzureUCConfigPostData) {
            self.data = data
        }
    }
}

extension DatadogContracts2.V2.Cost.AzureUcConfig.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AzureUCConfigPatchData

        public init(data: Datadog.AzureUCConfigPatchData) {
            self.data = data
        }
    }
}
