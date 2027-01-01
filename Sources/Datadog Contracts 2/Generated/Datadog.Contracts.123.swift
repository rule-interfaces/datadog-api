public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts2.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DataCapture: DataCapture.Interface, Sendable {
        public protocol Interface {
            var configuration: DatadogContracts2.V2.DataCapture.Configuration { get }
            var overrides: DatadogContracts2.V2.DataCapture.Overrides { get }
        }
    }
}

extension DatadogContracts2.V2.DataCapture: HTTP.Interface {}
