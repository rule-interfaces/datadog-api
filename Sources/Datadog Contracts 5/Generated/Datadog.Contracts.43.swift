public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts5.V2.IntegrationInterfaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ClaudeCompliance: ClaudeCompliance.Interface, Sendable {
        public protocol Interface {
            var accounts: DatadogContracts5.V2.IntegrationInterfaces.ClaudeCompliance.Accounts { get }
        }
    }
}

extension DatadogContracts5.V2.IntegrationInterfaces.ClaudeCompliance: HTTP.Interface {}
