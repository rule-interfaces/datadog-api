public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts12.V2.Integration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Aws: Aws.Interface, Sendable {
        public protocol Interface {
            var accounts: DatadogContracts12.V2.Integration.Aws.Accounts { get }
            var availableNamespaces: DatadogContracts12.V2.Integration.Aws.AvailableNamespaces { get }
            var eventBridge: DatadogContracts12.V2.Integration.Aws.EventBridge { get }
            var generateNewExternalId: DatadogContracts12.V2.Integration.Aws.GenerateNewExternalId { get }
            var iamPermissions: DatadogContracts12.V2.Integration.Aws.IamPermissions { get }
            var logs: DatadogContracts12.V2.Integration.Aws.Logs { get }
            var validateCcmConfig: DatadogContracts12.V2.Integration.Aws.ValidateCcmConfig { get }
            var validateManagedPolicy: DatadogContracts12.V2.Integration.Aws.ValidateManagedPolicy { get }
        }
    }
}

extension DatadogContracts12.V2.Integration.Aws: HTTP.Interface {}
