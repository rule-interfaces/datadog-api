public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts2.V2.Csm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ownership: Ownership.Interface, Sendable {
        public protocol Interface {
            var settings: DatadogContracts2.V2.Csm.Ownership.Settings { get }
        }
    }
}

extension DatadogContracts2.V2.Csm.Ownership: HTTP.Interface {}
