public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_19
public import Datadog_Types_22
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts12.V2.Integration.Oci {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tenancies: Tenancies.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.TenancyConfigList
            func create(_ request: DatadogContracts12.V2.Integration.Oci.Tenancies.Request.Create) async throws(Datadog.Failure) -> Datadog.TenancyConfig
            func get(tenancyOcid: String) async throws(Datadog.Failure) -> Datadog.TenancyConfig
            func update(tenancyOcid: String, _ request: DatadogContracts12.V2.Integration.Oci.Tenancies.Request.Update) async throws(Datadog.Failure) -> Datadog.TenancyConfig
            func delete(tenancyOcid: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts12.V2.Integration.Oci.Tenancies: HTTP.Interface {}

extension DatadogContracts12.V2.Integration.Oci.Tenancies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration/oci/tenancies"
    }
}

extension DatadogContracts12.V2.Integration.Oci.Tenancies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/integration/oci/tenancies"
        HTTP.Body.json(DatadogContracts12.V2.Integration.Oci.Tenancies.Request.Create.self)
    }
}

extension DatadogContracts12.V2.Integration.Oci.Tenancies.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration/oci/tenancies"
        \.tenancyOcid
    }
}

extension DatadogContracts12.V2.Integration.Oci.Tenancies.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/integration/oci/tenancies"
        \.tenancyOcid
        HTTP.Body.json(DatadogContracts12.V2.Integration.Oci.Tenancies.Request.Update.self)
    }
}

extension DatadogContracts12.V2.Integration.Oci.Tenancies.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/integration/oci/tenancies"
        \.tenancyOcid
    }
}

extension DatadogContracts12.V2.Integration.Oci.Tenancies {
    public enum Request {}
}

extension DatadogContracts12.V2.Integration.Oci.Tenancies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateTenancyConfigData

        public init(data: Datadog.CreateTenancyConfigData) {
            self.data = data
        }
    }
}

extension DatadogContracts12.V2.Integration.Oci.Tenancies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UpdateTenancyConfigData

        public init(data: Datadog.UpdateTenancyConfigData) {
            self.data = data
        }
    }
}
