public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts14.V1.Synthetics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ci: Ci.Interface, Sendable {
        public protocol Interface {
            var batch: DatadogContracts14.V1.Synthetics.Ci.Batch { get }
        }
    }
}

extension DatadogContracts14.V1.Synthetics.Ci: HTTP.Interface {}
