public import Datadog_Types
public import Datadog_Types_23
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Validate: Validate.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Validate.RequestValues.CallAsFunction) async throws(Datadog.Failure)
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Validate: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Validate.Run: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/security_monitoring/configuration/integration_config/validate"
        HTTP.Body.json(DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Validate.RequestValues.CallAsFunction.self)
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Validate {
    public enum RequestValues {}
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.Validate.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SecurityMonitoringIntegrationCredentialsValidateData

        public init(data: Datadog.SecurityMonitoringIntegrationCredentialsValidateData) {
            self.data = data
        }
    }
}
