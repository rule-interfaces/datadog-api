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

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Health {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts11.V2.SecurityMonitoring.Rules.Health.Batch.Request.Create) async throws(Datadog.Failure) -> Datadog.SecurityMonitoringRuleHealthListResponse
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Health.Batch: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Health.Batch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security_monitoring/rules/health/batch"
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.Rules.Health.Batch.Request.Create.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Health.Batch {
    public enum Request {}
}

extension DatadogContracts11.V2.SecurityMonitoring.Rules.Health.Batch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringRuleHealthBatchGetRequestData

        public init(data: Datadog.SecurityMonitoringRuleHealthBatchGetRequestData) {
            self.data = data
        }
    }
}
