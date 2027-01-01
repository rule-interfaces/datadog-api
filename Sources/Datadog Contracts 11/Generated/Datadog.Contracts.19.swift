public import Datadog_Types
public import Datadog_Types_14
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Validation: Validation.Interface, Sendable {
        public protocol Interface {
            func create(_ request: DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.Validation.Request.Create) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.Validation: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.Validation.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security_monitoring/configuration/suppressions/validation"
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.Validation.Request.Create.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.Validation {
    public enum Request {}
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.Suppressions.Validation.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringSuppressionCreateData

        public init(data: Datadog.SecurityMonitoringSuppressionCreateData) {
            self.data = data
        }
    }
}
