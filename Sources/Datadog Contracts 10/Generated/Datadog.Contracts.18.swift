public import Datadog_Types
public import Datadog_Types_11
public import Datadog_Types_17
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts10.V2.Incidents.Config.Global {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Datadog.Failure) -> Datadog.GlobalIncidentSettingsResponse
            func update(_ request: DatadogContracts10.V2.Incidents.Config.Global.Settings.Request.Update) async throws(Datadog.Failure) -> Datadog.GlobalIncidentSettingsResponse
        }
    }
}

extension DatadogContracts10.V2.Incidents.Config.Global.Settings: HTTP.Interface {}

extension DatadogContracts10.V2.Incidents.Config.Global.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/incidents/config/global/settings"
    }
}

extension DatadogContracts10.V2.Incidents.Config.Global.Settings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/incidents/config/global/settings"
        HTTP.Body.json(DatadogContracts10.V2.Incidents.Config.Global.Settings.Request.Update.self)
    }
}

extension DatadogContracts10.V2.Incidents.Config.Global.Settings {
    public enum Request {}
}

extension DatadogContracts10.V2.Incidents.Config.Global.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GlobalIncidentSettingsDataRequest

        public init(data: Datadog.GlobalIncidentSettingsDataRequest) {
            self.data = data
        }
    }
}
