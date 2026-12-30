public import Coder
public import Datadog_Types
public import Datadog_Types_11
public import Datadog_Types_21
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

extension DatadogContracts10.V2.Incidents.Config {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GoogleMeetConfigurations: GoogleMeetConfigurations.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts10.V2.Incidents.Config.GoogleMeetConfigurations.Request.Create) async throws(Datadog.Failure) -> Datadog.IncidentGoogleMeetConfigurationResponse
            func update(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts10.V2.Incidents.Config.GoogleMeetConfigurations.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.IncidentGoogleMeetConfigurationResponse
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.GoogleMeetConfigurations: HTTP.Interface {}

extension DatadogContracts10.V2.Incidents.Config.GoogleMeetConfigurations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/incidents/config/google-meet-configurations"
        HTTP.Body.json(DatadogContracts10.V2.Incidents.Config.GoogleMeetConfigurations.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.GoogleMeetConfigurations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/incidents/config/google-meet-configurations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts10.V2.Incidents.Config.GoogleMeetConfigurations.Request.Update.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.GoogleMeetConfigurations {
    public enum Request {}
}

extension DatadogContracts10.V2.Incidents.Config.GoogleMeetConfigurations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentGoogleMeetConfigurationDataRequest

        public init(data: Datadog.IncidentGoogleMeetConfigurationDataRequest) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.GoogleMeetConfigurations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentGoogleMeetConfigurationPatchDataRequest

        public init(data: Datadog.IncidentGoogleMeetConfigurationPatchDataRequest) {
            self.data = data
        }
    }
}
