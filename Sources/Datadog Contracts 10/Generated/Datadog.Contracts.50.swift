public import Coder
public import Datadog_Types
public import Datadog_Types_12
public import Datadog_Types_23
import Form_IETF_RFC_4122
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension DatadogContracts10.V2.Incidents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TimestampOverrides: TimestampOverrides.Interface, Sendable {
        public protocol Interface {
            func list(incidentId: String) async throws(Datadog.Failure) -> Datadog.IncidentTimestampOverridesResponse
            func create(incidentId: String, _ request: DatadogContracts10.V2.Incidents.TimestampOverrides.Request.Create) async throws(Datadog.Failure) -> Datadog.IncidentTimestampOverrideResponse
            func update(
                incidentId: String,
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts10.V2.Incidents.TimestampOverrides.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.IncidentTimestampOverrideResponse
            func delete(incidentId: String, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts10.V2.Incidents.TimestampOverrides: HTTP.Interface {}

extension DatadogContracts10.V2.Incidents.TimestampOverrides.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/incidents"
        \.incidentId
        "timestamp-overrides"
    }
}

extension DatadogContracts10.V2.Incidents.TimestampOverrides.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/incidents"
        \.incidentId
        "timestamp-overrides"
        HTTP.Body.json(DatadogContracts10.V2.Incidents.TimestampOverrides.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Incidents.TimestampOverrides.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/incidents"
        \.incidentId
        "timestamp-overrides"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts10.V2.Incidents.TimestampOverrides.Request.Update.self)
    }
}

extension DatadogContracts10.V2.Incidents.TimestampOverrides.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v2/incidents"
        \.incidentId
        "timestamp-overrides"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension DatadogContracts10.V2.Incidents.TimestampOverrides {
    public enum Request {}
}

extension DatadogContracts10.V2.Incidents.TimestampOverrides.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentTimestampOverrideDataRequest

        public init(data: Datadog.IncidentTimestampOverrideDataRequest) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Incidents.TimestampOverrides.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentTimestampOverridePatchDataRequest

        public init(data: Datadog.IncidentTimestampOverridePatchDataRequest) {
            self.data = data
        }
    }
}
