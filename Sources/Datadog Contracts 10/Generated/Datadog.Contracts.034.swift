public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts10.V2.Rum {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Recover: Recover.Interface, Sendable {
        public protocol Interface {
            var count: DatadogContracts10.V2.Rum.Recover.Count { get }
            var requests: DatadogContracts10.V2.Rum.Recover.Requests { get }
            var sessions: DatadogContracts10.V2.Rum.Recover.Sessions { get }
        }
    }
}

extension DatadogContracts10.V2.Rum.Recover: HTTP.Interface {}
