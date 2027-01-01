public import Datadog_Types
public import Datadog_Types_19
public import Datadog_Types_22
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts11.V2.SecurityMonitoring.Configuration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SecurityFilters: SecurityFilters.Interface, Sendable {
        public protocol Interface {
            var versions: DatadogContracts11.V2.SecurityMonitoring.Configuration.SecurityFilters.Versions { get }
            func list() async throws(Datadog.Failure) -> Datadog.SecurityFiltersResponse
            func create(_ request: DatadogContracts11.V2.SecurityMonitoring.Configuration.SecurityFilters.Request.Create) async throws(Datadog.Failure) -> Datadog.SecurityFilterResponse
            func get(securityFilterId: String) async throws(Datadog.Failure) -> Datadog.SecurityFilterResponse
            func update(
                securityFilterId: String,
                _ request: DatadogContracts11.V2.SecurityMonitoring.Configuration.SecurityFilters.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.SecurityFilterResponse
            func delete(securityFilterId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.SecurityFilters: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.SecurityFilters.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security_monitoring/configuration/security_filters"
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.SecurityFilters.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security_monitoring/configuration/security_filters"
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.Configuration.SecurityFilters.Request.Create.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.SecurityFilters.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v2/security_monitoring/configuration/security_filters/versions")
        "api/v2/security_monitoring/configuration/security_filters"
        \.securityFilterId
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.SecurityFilters.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/security_monitoring/configuration/security_filters"
        \.securityFilterId
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.Configuration.SecurityFilters.Request.Update.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.SecurityFilters.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/security_monitoring/configuration/security_filters"
        \.securityFilterId
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.SecurityFilters {
    public enum Request {}
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.SecurityFilters.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityFilterCreateData

        public init(data: Datadog.SecurityFilterCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.SecurityFilters.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityFilterUpdateData

        public init(data: Datadog.SecurityFilterUpdateData) {
            self.data = data
        }
    }
}
