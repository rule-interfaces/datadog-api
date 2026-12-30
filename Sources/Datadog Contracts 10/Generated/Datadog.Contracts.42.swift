public import Datadog_Types
public import Datadog_Types_11
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts10.V2.Incidents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configurations: Configurations.Interface, Sendable {
        public protocol Interface {
            func create(incidentId: String, _ request: DatadogContracts10.V2.Incidents.Configurations.Request.Create) async throws(Datadog.Failure) -> Datadog.IncidentConfigurationResponse
            func update(incidentId: String, _ request: DatadogContracts10.V2.Incidents.Configurations.Request.Update) async throws(Datadog.Failure) -> Datadog.IncidentConfigurationResponse
        }
    }
}

extension DatadogContracts10.V2.Incidents.Configurations: HTTP.Interface {}

extension DatadogContracts10.V2.Incidents.Configurations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/incidents"
        \.incidentId
        "configurations"
        HTTP.Body.json(DatadogContracts10.V2.Incidents.Configurations.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Incidents.Configurations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/incidents"
        \.incidentId
        "configurations"
        HTTP.Body.json(DatadogContracts10.V2.Incidents.Configurations.Request.Update.self)
    }
}

extension DatadogContracts10.V2.Incidents.Configurations {
    public enum Request {}
}

extension DatadogContracts10.V2.Incidents.Configurations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentConfigurationDataRequest

        public init(data: Datadog.IncidentConfigurationDataRequest) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Incidents.Configurations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentConfigurationPatchDataRequest

        public init(data: Datadog.IncidentConfigurationPatchDataRequest) {
            self.data = data
        }
    }
}
