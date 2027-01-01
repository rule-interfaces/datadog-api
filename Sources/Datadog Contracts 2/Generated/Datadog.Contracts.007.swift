public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts2.V2.Ci {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Github: Github.Interface, Sendable {
        public protocol Interface {
            var accounts: DatadogContracts2.V2.Ci.Github.Accounts { get }
        }
    }
}

extension DatadogContracts2.V2.Ci.Github: HTTP.Interface {}
