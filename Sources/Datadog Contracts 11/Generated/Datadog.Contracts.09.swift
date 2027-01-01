public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AwsIdentityCenter: AwsIdentityCenter.Interface, Sendable {
        public protocol Interface {
            var awsAccounts: DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.AwsIdentityCenter.AwsAccounts { get }
        }
    }
}

extension DatadogContracts11.V2.SecurityMonitoring.Configuration.IntegrationConfig.AwsIdentityCenter: HTTP.Interface {}
