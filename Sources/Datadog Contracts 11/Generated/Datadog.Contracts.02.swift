public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts11.V2.IntegrationInterfaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AnthropicUsageAndCosts: AnthropicUsageAndCosts.Interface, Sendable {
        public protocol Interface {
            var accounts: DatadogContracts11.V2.IntegrationInterfaces.AnthropicUsageAndCosts.Accounts { get }
        }
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.AnthropicUsageAndCosts: HTTP.Interface {}
