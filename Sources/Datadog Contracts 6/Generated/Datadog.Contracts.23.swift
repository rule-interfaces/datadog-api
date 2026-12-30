public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_20
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts6.V2.Cost {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AwsCurConfig: AwsCurConfig.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.AwsCURConfigsResponse
            func create(_ request: DatadogContracts6.V2.Cost.AwsCurConfig.Request.Create) async throws(Datadog.Failure) -> Datadog.AwsCurConfigResponse
            func get(cloudAccountId: Int64) async throws(Datadog.Failure) -> Datadog.AwsCurConfigResponse
            func update(cloudAccountId: Int64, _ request: DatadogContracts6.V2.Cost.AwsCurConfig.Request.Update) async throws(Datadog.Failure) -> Datadog.AwsCURConfigsResponse
            func delete(cloudAccountId: Int64) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts6.V2.Cost.AwsCurConfig: HTTP.Interface {}

extension DatadogContracts6.V2.Cost.AwsCurConfig.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cost/aws_cur_config"
    }
}

extension DatadogContracts6.V2.Cost.AwsCurConfig.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/cost/aws_cur_config"
        HTTP.Body.json(DatadogContracts6.V2.Cost.AwsCurConfig.Request.Create.self)
    }
}

extension DatadogContracts6.V2.Cost.AwsCurConfig.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/cost/aws_cur_config"
        \.cloudAccountId
    }
}

extension DatadogContracts6.V2.Cost.AwsCurConfig.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/cost/aws_cur_config"
        \.cloudAccountId
        HTTP.Body.json(DatadogContracts6.V2.Cost.AwsCurConfig.Request.Update.self)
    }
}

extension DatadogContracts6.V2.Cost.AwsCurConfig.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/cost/aws_cur_config"
        \.cloudAccountId
    }
}

extension DatadogContracts6.V2.Cost.AwsCurConfig {
    public enum Request {}
}

extension DatadogContracts6.V2.Cost.AwsCurConfig.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AwsCURConfigPostData

        public init(data: Datadog.AwsCURConfigPostData) {
            self.data = data
        }
    }
}

extension DatadogContracts6.V2.Cost.AwsCurConfig.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AwsCURConfigPatchData

        public init(data: Datadog.AwsCURConfigPatchData) {
            self.data = data
        }
    }
}
