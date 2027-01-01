public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts2.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CloudIntegration: CloudIntegration.Interface, Sendable {
        public protocol Interface {
            var accounts: DatadogContracts2.V2.CloudIntegration.Accounts { get }
            var schema: DatadogContracts2.V2.CloudIntegration.Schema { get }
        }
    }
}

extension DatadogContracts2.V2.CloudIntegration: HTTP.Interface {}
