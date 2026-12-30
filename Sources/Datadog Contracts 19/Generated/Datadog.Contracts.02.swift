public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts19.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Seats: Seats.Interface, Sendable {
        public protocol Interface {
            var users: DatadogContracts19.V2.Seats.Users { get }
        }
    }
}

extension DatadogContracts19.V2.Seats: HTTP.Interface {}
