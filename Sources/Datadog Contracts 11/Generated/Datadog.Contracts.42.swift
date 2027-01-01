public import Datadog_Types
public import Datadog_Types_14
public import Datadog_Types_19
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Hygiene {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Actions: Actions.Interface, Sendable {
        public protocol Interface {
            var batch: DatadogContracts11.V2.SecurityMonitoring.Rules.Hygiene.Actions.Batch { get }
            func get(ruleId: String) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringRuleHygieneActionResponse
            func create(
                ruleId: String,
                _ request: DatadogContracts11.V2.SecurityMonitoring.Rules.Hygiene.Actions.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringRuleHygieneActionResponse
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Hygiene.Actions: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Hygiene.Actions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security_monitoring/rules"
        \.ruleId
        "hygiene/actions"
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Hygiene.Actions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security_monitoring/rules"
        \.ruleId
        "hygiene/actions"
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.Rules.Hygiene.Actions.Request.Create.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Hygiene.Actions {
    public enum Request {}
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Hygiene.Actions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringRuleHygieneActionRequestData

        public init(data: Datadog.SecurityMonitoringRuleHygieneActionRequestData) {
            self.data = data
        }
    }
}
