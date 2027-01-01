public import Datadog_Types
public import Datadog_Types_11
public import Datadog_Types_4
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts10.V2.Security.Findings.Automation.InboxRules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reorder: Reorder.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: DatadogContracts10.V2.Security.Findings.Automation.InboxRules.Reorder.RequestValues.CallAsFunction
            ) async throws(Datadog.Failure) -> Datadog.InboxRuleReorderResponse
        }
    }
}

extension DatadogContracts10.V2.Security.Findings.Automation.InboxRules.Reorder: HTTP.Interface {}

extension DatadogContracts10.V2.Security.Findings.Automation.InboxRules.Reorder.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security/findings/automation/inbox_rules/reorder"
        HTTP.Body.json(DatadogContracts10.V2.Security.Findings.Automation.InboxRules.Reorder.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts10.V2.Security.Findings.Automation.InboxRules.Reorder {
    public enum RequestValues {}
}

extension DatadogContracts10.V2.Security.Findings.Automation.InboxRules.Reorder.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.InboxRuleReorderItem]

        public init(data: [Datadog.InboxRuleReorderItem]) {
            self.data = data
        }
    }
}
