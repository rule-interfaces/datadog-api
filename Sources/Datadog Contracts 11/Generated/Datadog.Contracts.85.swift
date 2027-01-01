public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts11.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SensitiveDataScanner: SensitiveDataScanner.Interface, Sendable {
        public protocol Interface {
            var config: DatadogContracts11.V2.SensitiveDataScanner.Config { get }
            var groups: DatadogContracts11.V2.SensitiveDataScanner.Groups { get }
        }
    }
}

extension DatadogContracts11.V2.SensitiveDataScanner: HTTP.Interface {}
