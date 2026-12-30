public import Datadog_Types
public import Datadog_Types_13
public import Datadog_Types_18
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts16.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OrgConfigs: OrgConfigs.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.OrgConfigListResponse
            func get(orgConfigName: String) async throws(Datadog.Failure) -> Datadog.OrgConfigGetResponse
            func update(orgConfigName: String, _ request: DatadogContracts16.V2.OrgConfigs.Request.Update) async throws(Datadog.Failure) -> Datadog.OrgConfigGetResponse
        }
    }
}

extension DatadogContracts16.V2.OrgConfigs: HTTP.Interface {}

extension DatadogContracts16.V2.OrgConfigs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/org_configs"
    }
}

extension DatadogContracts16.V2.OrgConfigs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/org_configs"
        \.orgConfigName
    }
}

extension DatadogContracts16.V2.OrgConfigs.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/org_configs"
        \.orgConfigName
        HTTP.Body.json(DatadogContracts16.V2.OrgConfigs.Request.Update.self)
    }
}

extension DatadogContracts16.V2.OrgConfigs {
    public enum Request {}
}

extension DatadogContracts16.V2.OrgConfigs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OrgConfigWrite

        public init(data: Datadog.OrgConfigWrite) {
            self.data = data
        }
    }
}
