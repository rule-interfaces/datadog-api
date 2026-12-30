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

extension DatadogContracts12.V2.Integration.Opsgenie {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Services: Services.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Datadog.Failure) -> Datadog.OpsgenieServicesResponse
            func create(_ request: DatadogContracts12.V2.Integration.Opsgenie.Services.Request.Create) async throws(Datadog.Failure) -> Datadog.OpsgenieServiceResponse
            func get(integrationServiceId: String) async throws(Datadog.Failure) -> Datadog.OpsgenieServiceResponse
            func update(integrationServiceId: String, _ request: DatadogContracts12.V2.Integration.Opsgenie.Services.Request.Update) async throws(Datadog.Failure) -> Datadog.OpsgenieServiceResponse
            func delete(integrationServiceId: String) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts12.V2.Integration.Opsgenie.Services: HTTP.Interface {}

extension DatadogContracts12.V2.Integration.Opsgenie.Services.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration/opsgenie/services"
    }
}

extension DatadogContracts12.V2.Integration.Opsgenie.Services.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/integration/opsgenie/services"
        HTTP.Body.json(DatadogContracts12.V2.Integration.Opsgenie.Services.Request.Create.self)
    }
}

extension DatadogContracts12.V2.Integration.Opsgenie.Services.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/integration/opsgenie/services"
        \.integrationServiceId
    }
}

extension DatadogContracts12.V2.Integration.Opsgenie.Services.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/integration/opsgenie/services"
        \.integrationServiceId
        HTTP.Body.json(DatadogContracts12.V2.Integration.Opsgenie.Services.Request.Update.self)
    }
}

extension DatadogContracts12.V2.Integration.Opsgenie.Services.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/integration/opsgenie/services"
        \.integrationServiceId
    }
}

extension DatadogContracts12.V2.Integration.Opsgenie.Services {
    public enum Request {}
}

extension DatadogContracts12.V2.Integration.Opsgenie.Services.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OpsgenieServiceCreateData

        public init(data: Datadog.OpsgenieServiceCreateData) {
            self.data = data
        }
    }
}

extension DatadogContracts12.V2.Integration.Opsgenie.Services.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.OpsgenieServiceUpdateData

        public init(data: Datadog.OpsgenieServiceUpdateData) {
            self.data = data
        }
    }
}
