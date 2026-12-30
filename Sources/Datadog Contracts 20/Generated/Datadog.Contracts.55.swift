public import Datadog_Types
public import Datadog_Types_15
public import Datadog_Types_19
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts20.V2.Team {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PermissionSettings: PermissionSettings.Interface, Sendable {
        public protocol Interface {
            func list(teamId: String) async throws(Datadog.Failure) -> Datadog.TeamPermissionSettingsResponse
            func update(teamId: String, action: String, _ request: DatadogContracts20.V2.Team.PermissionSettings.Request.Update) async throws(Datadog.Failure) -> Datadog.TeamPermissionSettingResponse
        }
    }
}

extension DatadogContracts20.V2.Team.PermissionSettings: HTTP.Interface {}

extension DatadogContracts20.V2.Team.PermissionSettings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/team"
        \.teamId
        "permission-settings"
    }
}

extension DatadogContracts20.V2.Team.PermissionSettings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/team"
        \.teamId
        "permission-settings"
        \.action
        HTTP.Body.json(DatadogContracts20.V2.Team.PermissionSettings.Request.Update.self)
    }
}

extension DatadogContracts20.V2.Team.PermissionSettings {
    public enum Request {}
}

extension DatadogContracts20.V2.Team.PermissionSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.TeamPermissionSettingUpdate

        public init(data: Datadog.TeamPermissionSettingUpdate) {
            self.data = data
        }
    }
}
