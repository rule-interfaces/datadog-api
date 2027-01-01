public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts10.V2.Security {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApplicationSecurity: ApplicationSecurity.Interface, Sendable {
        public protocol Interface {
            var dataScanners: DatadogContracts10.V2.Security.ApplicationSecurity.DataScanners { get }
        }
    }
}

extension DatadogContracts10.V2.Security.ApplicationSecurity: HTTP.Interface {}
