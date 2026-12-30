public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts19.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SensitiveDataScanner: SensitiveDataScanner.Interface, Sendable {
        public protocol Interface {
            var config: DatadogContracts19.V2.SensitiveDataScanner.Config { get }
            var groups: DatadogContracts19.V2.SensitiveDataScanner.Groups { get }
        }
    }
}

extension DatadogContracts19.V2.SensitiveDataScanner: HTTP.Interface {}
