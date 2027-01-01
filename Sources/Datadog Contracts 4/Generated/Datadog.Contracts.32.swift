public import Datadog_Types
public import Datadog_Types_20
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts4.V2.Governance.Control {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NotificationSettings: NotificationSettings.Interface, Sendable {
        public protocol Interface {
            func get(detectionType: String) async throws(Datadog.Failure) -> Datadog.ControlNotificationSettingsResponse
            func update(
                detectionType: String,
                _ request: DatadogContracts4.V2.Governance.Control.NotificationSettings.Request.Update
            ) async throws(Datadog.Failure) -> Datadog.ControlNotificationSettingsResponse
        }
    }
}

extension DatadogContracts4.V2.Governance.Control.NotificationSettings: HTTP.Interface {}

extension DatadogContracts4.V2.Governance.Control.NotificationSettings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/governance/control"
        \.detectionType
        "notification_settings"
    }
}

extension DatadogContracts4.V2.Governance.Control.NotificationSettings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v2/governance/control"
        \.detectionType
        "notification_settings"
        HTTP.Body.json(DatadogContracts4.V2.Governance.Control.NotificationSettings.Request.Update.self)
    }
}

extension DatadogContracts4.V2.Governance.Control.NotificationSettings {
    public enum Request {}
}

extension DatadogContracts4.V2.Governance.Control.NotificationSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ControlNotificationSettingsUpdateData

        public init(data: Datadog.ControlNotificationSettingsUpdateData) {
            self.data = data
        }
    }
}
