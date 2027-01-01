public import Datadog_Types
public import Datadog_Types_10
public import Datadog_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts10.V2.Security.Findings.Automation.DueDateRules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reorder: Reorder.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ request: DatadogContracts10.V2.Security.Findings.Automation.DueDateRules.Reorder.RequestValues.CallAsFunction
            ) async throws(Datadog.Failure) -> Datadog.DueDateRuleReorderResponse
        }
    }
}

extension DatadogContracts10.V2.Security.Findings.Automation.DueDateRules.Reorder: HTTP.Interface {}

extension DatadogContracts10.V2.Security.Findings.Automation.DueDateRules.Reorder.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security/findings/automation/due_date_rules/reorder"
        HTTP.Body.json(DatadogContracts10.V2.Security.Findings.Automation.DueDateRules.Reorder.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts10.V2.Security.Findings.Automation.DueDateRules.Reorder {
    public enum RequestValues {}
}

extension DatadogContracts10.V2.Security.Findings.Automation.DueDateRules.Reorder.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.DueDateRuleReorderItem]

        public init(data: [Datadog.DueDateRuleReorderItem]) {
            self.data = data
        }
    }
}
