public import Datadog_Types
public import Datadog_Types_16
public import Datadog_Types_21
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.NotificationRules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SendNotificationPreview: SendNotificationPreview.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: DatadogContracts11.V2.SecurityMonitoring.Configuration.NotificationRules.SendNotificationPreview.RequestValues.CallAsFunction
            ) async throws(Datadog.Failure) -> Datadog.NotificationRulePreviewResponse
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.NotificationRules.SendNotificationPreview: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.NotificationRules.SendNotificationPreview.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security_monitoring/configuration/notification_rules/send_notification_preview"
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.Configuration.NotificationRules.SendNotificationPreview.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.NotificationRules.SendNotificationPreview {
    public enum RequestValues {}
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.NotificationRules.SendNotificationPreview.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreateNotificationRuleParametersData?

        public init(data: Datadog.CreateNotificationRuleParametersData? = nil) {
            self.data = data
        }
    }
}
