public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DatadogContracts18.V2.Rum {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Recover: Recover.Interface, Sendable {
        public protocol Interface {
            var count: DatadogContracts18.V2.Rum.Recover.Count { get }
            var requests: DatadogContracts18.V2.Rum.Recover.Requests { get }
            var sessions: DatadogContracts18.V2.Rum.Recover.Sessions { get }
        }
    }
}

extension DatadogContracts18.V2.Rum.Recover: HTTP.Interface {}
