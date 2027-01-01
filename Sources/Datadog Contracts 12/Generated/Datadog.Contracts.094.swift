public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts12.V2.Synthetics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Variables: Variables.Interface, Sendable {
        public protocol Interface {
            var jsonpatch: DatadogContracts12.V2.Synthetics.Variables.Jsonpatch { get }
        }
    }
}

extension DatadogContracts12.V2.Synthetics.Variables: HTTP.Interface {}
