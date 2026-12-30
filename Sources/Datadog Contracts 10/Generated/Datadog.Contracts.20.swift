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
    public struct GoogleChatConfigurations: GoogleChatConfigurations.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts10.V2.Incidents.Config.GoogleChatConfigurations.Request.Create) async throws(Datadog.Failure) -> Datadog.IncidentGoogleChatConfigurationResponse
            func update(
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: DatadogContracts10.V2.Incidents.Config.GoogleChatConfigurations.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.IncidentGoogleChatConfigurationResponse
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.GoogleChatConfigurations: HTTP.Interface {}

extension DatadogContracts10.V2.Incidents.Config.GoogleChatConfigurations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/incidents/config/google-chat-configurations"
        HTTP.Body.json(DatadogContracts10.V2.Incidents.Config.GoogleChatConfigurations.Request.Create.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.GoogleChatConfigurations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/incidents/config/google-chat-configurations"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(DatadogContracts10.V2.Incidents.Config.GoogleChatConfigurations.Request.Update.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.GoogleChatConfigurations {
    public enum Request {}
}

extension DatadogContracts10.V2.Incidents.Config.GoogleChatConfigurations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentGoogleChatConfigurationDataRequest

        public init(data: Datadog.IncidentGoogleChatConfigurationDataRequest) {
            self.data = data
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.GoogleChatConfigurations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentGoogleChatConfigurationPatchDataRequest

        public init(data: Datadog.IncidentGoogleChatConfigurationPatchDataRequest) {
            self.data = data
        }
    }
}
