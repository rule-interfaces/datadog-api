public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Unstable: Unstable.Interface, Sendable {
        public protocol Interface {
            var fleet: DatadogContracts.API.Unstable.Fleet { get }
        }
    }
}

extension DatadogContracts.API.Unstable: HTTP.Interface {}
