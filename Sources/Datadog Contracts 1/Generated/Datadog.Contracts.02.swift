public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts1.V2.Security {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApplicationSecurity: ApplicationSecurity.Interface, Sendable {
        public protocol Interface {
            var dataScanners: DatadogContracts1.V2.Security.ApplicationSecurity.DataScanners { get }
        }
    }
}

extension DatadogContracts1.V2.Security.ApplicationSecurity: HTTP.Interface {}
