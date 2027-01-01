public import Datadog_Types
public import Datadog_Types_22
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.AwsIdentityCenter {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AwsAccounts: AwsAccounts.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Datadog.Failure) -> Datadog.SecurityMonitoringAWSIdentityCenterAWSAccountsResponse
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.AwsIdentityCenter.AwsAccounts: HTTP.Interface {}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.AwsIdentityCenter.AwsAccounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/security_monitoring/configuration/integration_config/aws_identity_center/aws_accounts"
    }
}
