public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts11.V2.IntegrationInterfaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OpenaiUsageAndCosts: OpenaiUsageAndCosts.Interface, Sendable {
        public protocol Interface {
            var accounts: DatadogContracts11.V2.IntegrationInterfaces.OpenaiUsageAndCosts.Accounts { get }
        }
    }
}

extension DatadogContracts11.V2.IntegrationInterfaces.OpenaiUsageAndCosts: HTTP.Interface {}
