public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts7.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Eudm: Eudm.Interface, Sendable {
        public protocol Interface {
            var devices: DatadogContracts7.V2.Eudm.Devices { get }
        }
    }
}

extension DatadogContracts7.V2.Eudm: HTTP.Interface {}
