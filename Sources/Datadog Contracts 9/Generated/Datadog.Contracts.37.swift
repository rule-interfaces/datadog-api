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

extension DatadogContracts9.V2.Governance {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct NotificationSettings: NotificationSettings.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Datadog.Failure) -> Datadog.GovernanceNotificationSettingsResponse
            func update(_ request: DatadogContracts9.V2.Governance.NotificationSettings.Request.Update) async throws(Datadog.Failure) -> Datadog.GovernanceNotificationSettingsResponse
        }
    }
}

extension DatadogContracts9.V2.Governance.NotificationSettings: HTTP.Interface {}

extension DatadogContracts9.V2.Governance.NotificationSettings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/governance/notification_settings"
    }
}

extension DatadogContracts9.V2.Governance.NotificationSettings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v2/governance/notification_settings"
        HTTP.Body.json(DatadogContracts9.V2.Governance.NotificationSettings.Request.Update.self)
    }
}

extension DatadogContracts9.V2.Governance.NotificationSettings {
    public enum Request {}
}

extension DatadogContracts9.V2.Governance.NotificationSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.GovernanceNotificationSettingsUpdateData

        public init(data: Datadog.GovernanceNotificationSettingsUpdateData) {
            self.data = data
        }
    }
}
