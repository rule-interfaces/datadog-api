public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts13.V2.Usage {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Summary: Summary.Interface, Sendable {
        public protocol Interface {
            var availableFields: DatadogContracts13.V2.Usage.Summary.AvailableFields { get }
        }
    }
}

extension DatadogContracts13.V2.Usage.Summary: HTTP.Interface {}
