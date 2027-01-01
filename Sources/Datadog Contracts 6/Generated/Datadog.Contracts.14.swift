public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts6.V2.Integration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Aws: Aws.Interface, Sendable {
        public protocol Interface {
            var accounts: DatadogContracts6.V2.Integration.Aws.Accounts { get }
            var availableNamespaces: DatadogContracts6.V2.Integration.Aws.AvailableNamespaces { get }
            var eventBridge: DatadogContracts6.V2.Integration.Aws.EventBridge { get }
            var generateNewExternalId: DatadogContracts6.V2.Integration.Aws.GenerateNewExternalId { get }
            var iamPermissions: DatadogContracts6.V2.Integration.Aws.IamPermissions { get }
            var logs: DatadogContracts6.V2.Integration.Aws.Logs { get }
            var validateCcmConfig: DatadogContracts6.V2.Integration.Aws.ValidateCcmConfig { get }
            var validateManagedPolicy: DatadogContracts6.V2.Integration.Aws.ValidateManagedPolicy { get }
        }
    }
}

extension DatadogContracts6.V2.Integration.Aws: HTTP.Interface {}
