public import Datadog_Types
public import Datadog_Types_20
public import Datadog_Types_21
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts1.V2.Security.Findings.NotificationRules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Preview: Preview.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: DatadogContracts1.V2.Security.Findings.NotificationRules.Preview.RequestValues.CallAsFunction
            ) async throws(Datadog.Failure) -> Datadog.FindingNotificationPreviewResponse
        }
    }
}

extension DatadogContracts1.V2.Security.Findings.NotificationRules.Preview: HTTP.Interface {}

extension DatadogContracts1.V2.Security.Findings.NotificationRules.Preview.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security/findings/notification_rules/preview"
        HTTP.Body.json(DatadogContracts1.V2.Security.Findings.NotificationRules.Preview.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts1.V2.Security.Findings.NotificationRules.Preview {
    public enum RequestValues {}
}

extension DatadogContracts1.V2.Security.Findings.NotificationRules.Preview.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.PreviewFindingNotificationRuleData

        public init(data: Datadog.PreviewFindingNotificationRuleData) {
            self.data = data
        }
    }
}
