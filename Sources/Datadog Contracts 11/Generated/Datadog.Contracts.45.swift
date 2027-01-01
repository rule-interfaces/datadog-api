import Coder_Macros
public import Datadog_Types
public import Datadog_Types_14
public import Datadog_Types_22
public import Datadog_Types_7
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts11.V2.SecurityMonitoring.Rules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Test: Test.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts11.V2.SecurityMonitoring.Rules.Test.RequestValues.CallAsFunction) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringRuleTestResponse
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Test: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Test.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security_monitoring/rules/test"
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.Rules.Test.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Test {
    public enum RequestValues {}
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Test.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var rule: Datadog.SecurityMonitoringStandardRuleTestPayload?
        @Named("ruleQueryPayloads")
        public var ruleQueryPayloads: [Datadog.SecurityMonitoringRuleQueryPayload]?

        public init(rule: Datadog.SecurityMonitoringStandardRuleTestPayload? = nil, ruleQueryPayloads: [Datadog.SecurityMonitoringRuleQueryPayload]? = nil) {
            self.rule = rule
            self.ruleQueryPayloads = ruleQueryPayloads
        }
    }
}
