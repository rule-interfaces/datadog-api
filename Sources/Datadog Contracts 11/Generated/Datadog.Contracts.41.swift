public import Datadog_Types
public import Datadog_Types_19
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Hygiene.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: DatadogContracts11.V2.SecurityMonitoring.Rules.Hygiene.Actions.Batch.Request.Create
            ) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringRuleHygieneActionListResponse
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Hygiene.Actions.Batch: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Hygiene.Actions.Batch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security_monitoring/rules/hygiene/actions/batch"
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.Rules.Hygiene.Actions.Batch.Request.Create.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Hygiene.Actions.Batch {
    public enum Request {}
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Hygiene.Actions.Batch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringRuleHygieneActionBatchRequestData

        public init(data: Datadog.SecurityMonitoringRuleHygieneActionBatchRequestData) {
            self.data = data
        }
    }
}
