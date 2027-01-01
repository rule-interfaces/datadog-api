public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts6.V2.Integration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Gcp: Gcp.Interface, Sendable {
        public protocol Interface {
            var accounts: DatadogContracts6.V2.Integration.Gcp.Accounts { get }
            var stsDelegate: DatadogContracts6.V2.Integration.Gcp.StsDelegate { get }
        }
    }
}

extension DatadogContracts6.V2.Integration.Gcp: HTTP.Interface {}
