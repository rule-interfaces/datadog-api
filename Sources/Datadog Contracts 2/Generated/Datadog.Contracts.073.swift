public import Datadog_Types
public import Datadog_Types_17
public import Datadog_Types_20
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts2.V2.Cost {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GcpUcConfig: GcpUcConfig.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.GCPUsageCostConfigsResponse
            func create(_ request: DatadogContracts2.V2.Cost.GcpUcConfig.Request.Create) async throws(Datadog.Failure) -> Datadog.GCPUsageCostConfigResponse
            func get(cloudAccountId: Int64) async throws(Datadog.Failure) -> Datadog.GcpUcConfigResponse
            func update(cloudAccountId: Int64, _ request: DatadogContracts2.V2.Cost.GcpUcConfig.Request.Update) async throws(Datadog.Failure) -> Datadog.GCPUsageCostConfigResponse
            func delete(cloudAccountId: Int64) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts2.V2.Cost.GcpUcConfig: HTTP.Interface {}

extension DatadogContracts2.V2.Cost.GcpUcConfig.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cost/gcp_uc_config"
    }
}

extension DatadogContracts2.V2.Cost.GcpUcConfig.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/cost/gcp_uc_config"
        HTTP.Body.json(DatadogContracts2.V2.Cost.GcpUcConfig.Request.Create.self)
    }
}

extension DatadogContracts2.V2.Cost.GcpUcConfig.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cost/gcp_uc_config"
        \.cloudAccountId
    }
}

extension DatadogContracts2.V2.Cost.GcpUcConfig.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/cost/gcp_uc_config"
        \.cloudAccountId
        HTTP.Body.json(DatadogContracts2.V2.Cost.GcpUcConfig.Request.Update.self)
    }
}

extension DatadogContracts2.V2.Cost.GcpUcConfig.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/cost/gcp_uc_config"
        \.cloudAccountId
    }
}

extension DatadogContracts2.V2.Cost.GcpUcConfig {
    public enum Request {}
}

extension DatadogContracts2.V2.Cost.GcpUcConfig.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GCPUsageCostConfigPostData

        public init(data: Datadog.GCPUsageCostConfigPostData) {
            self.data = data
        }
    }
}

extension DatadogContracts2.V2.Cost.GcpUcConfig.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GCPUsageCostConfigPatchData

        public init(data: Datadog.GCPUsageCostConfigPatchData) {
            self.data = data
        }
    }
}
