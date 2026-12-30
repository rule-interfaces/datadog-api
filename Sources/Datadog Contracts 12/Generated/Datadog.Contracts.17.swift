public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts12.V2.Integration {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Gcp: Gcp.Interface, Sendable {
        public protocol Interface {
            var accounts: DatadogContracts12.V2.Integration.Gcp.Accounts { get }
            var stsDelegate: DatadogContracts12.V2.Integration.Gcp.StsDelegate { get }
        }
    }
}

extension DatadogContracts12.V2.Integration.Gcp: HTTP.Interface {}
